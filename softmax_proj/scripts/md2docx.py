#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
md2docx.py —— 把 report/report.md 导出为 report/report.docx（python-docx）。

支持的 Markdown 子集：# 标题（1–4 级）、段落、**粗体**、`行内代码`、无序/有序列表、
管道表格、```代码块```、> 引用、![图题](相对路径) 图片（嵌入 PNG 并加图题）。

  python scripts/md2docx.py [report/report.md] [report/report.docx]
"""
import datetime
import json
import os
import re
import sys

from docx import Document
from docx.enum.table import WD_TABLE_ALIGNMENT
from docx.enum.text import WD_ALIGN_PARAGRAPH, WD_BREAK
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Cm, Pt, RGBColor
from docx.text.paragraph import Paragraph

CJK_FONT = "宋体"
CJK_HEAD = "黑体"
LATIN_FONT = "Times New Roman"
MONO_FONT = "Consolas"


def set_font(run, size=None, bold=None, mono=False, color=None, cjk=CJK_FONT):
    run.font.name = MONO_FONT if mono else LATIN_FONT
    rpr = run._element.get_or_add_rPr()
    rfonts = rpr.find(qn("w:rFonts"))
    if rfonts is None:
        rfonts = OxmlElement("w:rFonts")
        rpr.append(rfonts)
    rfonts.set(qn("w:eastAsia"), cjk)
    if size:
        run.font.size = Pt(size)
    if bold is not None:
        run.font.bold = bold
    if color:
        run.font.color.rgb = RGBColor(*color)


INLINE = re.compile(r"(\*\*.+?\*\*|`[^`]+`)")


def add_inline(par, text, size=12, bold=False):
    text = text.replace("&nbsp;", "\u00a0")
    for tok in INLINE.split(text):
        if not tok:
            continue
        if tok.startswith("**") and tok.endswith("**"):
            set_font(par.add_run(tok[2:-2]), size=size, bold=True)
        elif tok.startswith("`") and tok.endswith("`"):
            set_font(par.add_run(tok[1:-1]), size=size - 0.5, mono=True, bold=bold)
        else:
            set_font(par.add_run(tok), size=size, bold=bold)


def shade(cell, fill):
    tcpr = cell._element.get_or_add_tcPr()
    shd = OxmlElement("w:shd")
    shd.set(qn("w:val"), "clear")
    shd.set(qn("w:color"), "auto")
    shd.set(qn("w:fill"), fill)
    tcpr.append(shd)


def add_table(doc, rows):
    ncol = max(len(r) for r in rows)
    tbl = doc.add_table(rows=len(rows), cols=ncol)
    tbl.style = "Table Grid"
    tbl.alignment = WD_TABLE_ALIGNMENT.CENTER
    size = 11 if ncol <= 4 else (9 if ncol <= 7 else (8 if ncol <= 10 else 7))
    for i, r in enumerate(rows):
        trPr = tbl.rows[i]._tr.get_or_add_trPr()
        trPr.append(OxmlElement("w:cantSplit"))
        if i == 0:
            trPr.append(OxmlElement("w:tblHeader"))
        for j in range(ncol):
            cell = tbl.cell(i, j)
            par = cell.paragraphs[0]
            par.paragraph_format.space_after = Pt(0)
            par.paragraph_format.space_before = Pt(0)
            par.paragraph_format.line_spacing = 1.0
            add_inline(par, r[j].strip() if j < len(r) else "", size=size, bold=(i == 0))
            if i == 0:
                shade(cell, "D9E2F3")
                par.alignment = WD_ALIGN_PARAGRAPH.CENTER
    doc.add_paragraph().paragraph_format.space_after = Pt(2)


def split_row(line):
    """Split a markdown table row. `\\|` is a literal pipe inside a cell."""
    line = line.strip()
    if line.startswith("|"):
        line = line[1:]
    if line.endswith("|"):
        line = line[:-1]
    cells, buf, esc = [], [], False
    for ch in line:
        if esc:
            buf.append(ch)
            esc = False
        elif ch == "\\":
            esc = True
        elif ch == "|":
            cells.append("".join(buf).strip())
            buf = []
        else:
            buf.append(ch)
    cells.append("".join(buf).strip())
    return cells


def _fld(kind):
    el = OxmlElement("w:fldChar")
    el.set(qn("w:fldCharType"), kind)
    return el


def add_page_field(paragraph):
    run = paragraph.add_run()
    instr = OxmlElement("w:instrText")
    instr.set(qn("xml:space"), "preserve")
    instr.text = " PAGE "
    run._r.append(_fld("begin"))
    run._r.append(instr)
    run._r.append(_fld("end"))
    set_font(run, size=9)


def add_toc(doc):
    h = doc.add_heading(level=2)
    h.paragraph_format.space_before = Pt(8)
    h.paragraph_format.space_after = Pt(4)
    set_font(h.add_run("目录"), size=12.5, bold=True, color=(0, 0, 0), cjk=CJK_HEAD)
    par = doc.add_paragraph()
    set_font(par.add_run("__TOC_STATIC__"), size=9)


def add_bookmark(paragraph, name, bid):
    start = OxmlElement("w:bookmarkStart")
    start.set(qn("w:id"), str(bid))
    start.set(qn("w:name"), name)
    end = OxmlElement("w:bookmarkEnd")
    end.set(qn("w:id"), str(bid))
    paragraph._p.insert(0, start)
    paragraph._p.append(end)


def add_pageref(paragraph, name):
    run = paragraph.add_run()
    instr = OxmlElement("w:instrText")
    instr.set(qn("xml:space"), "preserve")
    instr.text = " PAGEREF %s \\h " % name
    run._r.append(_fld("begin"))
    run._r.append(instr)
    run._r.append(_fld("end"))
    set_font(run, size=9)


def fill_static_toc(doc):
    # Only headings after the TOC marker. The two title lines sit before it and are not entries.
    headings = []
    seen = False
    for p in doc.paragraphs:
        if p.text.strip() == "__TOC_STATIC__":
            seen = True
            continue
        if not seen:
            continue
        if p.style.name in ("Heading 1", "Heading 2"):
            t = p.text.strip()
            if t and t != "目录":
                headings.append((p.style.name, t, "toc_%d" % len(headings)))
    for p in doc.paragraphs:
        if p.text.strip() == "__TOC_STATIC__":
            anchor = p._element
            parent = anchor.getparent()
            cursor = anchor
            for style_name, title, bname in headings:
                new_el = OxmlElement("w:p")
                cursor.addnext(new_el)
                cursor = new_el
                np = Paragraph(new_el, doc)
                np.paragraph_format.space_after = Pt(1)
                np.paragraph_format.space_before = Pt(0)
                if style_name == "Heading 2":
                    np.paragraph_format.left_indent = Cm(0.5)
                    set_font(np.add_run(title + "  "), size=9)
                else:
                    set_font(np.add_run(title + "  "), size=10, bold=True)
                add_pageref(np, bname)
            parent.remove(anchor)
            break
            break


def set_metadata(doc, base):
    cp = doc.core_properties
    cp.title = "面向 Transformer 的 Softmax 算子定点加速电路"
    cp.subject = "先进数字集成电路设计 课程作业 题13"
    cp.category = "课程设计报告"
    cp.comments = "数据由 scripts/build_report.py 从 results/ 自动填入；不手抄、不编造。"
    names = []
    mpath = os.path.join(base, "members.json")
    if os.path.exists(mpath):
        try:
            with open(mpath, encoding="utf-8") as f:
                data = json.load(f)
            if isinstance(data, dict):
                data = data.get("members", [])
            names = [str(m.get("name", "")) for m in data if isinstance(m, dict)]
        except Exception:
            names = []
    names = [n for n in names if n and n != "（填写）"]
    author = "、".join(names)
    if author:
        cp.author = author
    now = datetime.datetime.now()
    cp.created = now
    cp.modified = now


def enable_update_fields(doc):
    settings = doc.settings.element
    el = OxmlElement("w:updateFields")
    el.set(qn("w:val"), "true")
    settings.append(el)


def convert(md_path, docx_path):
    base = os.path.dirname(os.path.abspath(md_path))
    with open(md_path, "r", encoding="utf-8") as f:
        lines = f.read().splitlines()

    doc = Document()
    sec = doc.sections[0]
    sec.page_width, sec.page_height = Cm(21.0), Cm(29.7)
    sec.left_margin = sec.right_margin = Cm(2.2)
    sec.top_margin = sec.bottom_margin = Cm(2.2)
    footer = sec.footer
    footer.is_linked_to_previous = False
    fp = footer.paragraphs[0]
    fp.alignment = WD_ALIGN_PARAGRAPH.CENTER
    set_font(fp.add_run("题 13 · Softmax 加速器 · "), size=9)
    add_page_field(fp)
    enable_update_fields(doc)
    st = doc.styles["Normal"]
    st.font.name = LATIN_FONT
    st.font.size = Pt(12)
    st.element.rPr.rFonts.set(qn("w:eastAsia"), CJK_FONT)

    i, n = 0, len(lines)
    fig_no = 0
    toc_done = False
    bookmark_id = 1
    while i < n:
        line = lines[i]
        s = line.strip()
        if not s:
            i += 1
            continue
        if s.startswith("```"):                                   # code block
            i += 1
            code = []
            while i < n and not lines[i].strip().startswith("```"):
                code.append(lines[i])
                i += 1
            i += 1
            par = doc.add_paragraph()
            par.paragraph_format.left_indent = Cm(0.5)
            par.paragraph_format.space_after = Pt(4)
            par.paragraph_format.line_spacing = 1.0
            set_font(par.add_run("\n".join(code)), size=8.5, mono=True)
            continue
        m = re.match(r"^(#{1,4})\s+(.*)$", s)
        if m:                                                     # heading
            level = len(m.group(1))
            title = m.group(2).replace("`", "")
            if title.startswith("摘要") and not toc_done:
                br = doc.add_paragraph().add_run()
                br.add_break(WD_BREAK.PAGE)
                add_toc(doc)
                toc_done = True
            h = doc.add_heading(level=level)
            h.paragraph_format.space_before = Pt(12 if level <= 2 else 8)
            h.paragraph_format.space_after = Pt(6)
            set_font(h.add_run(title), size={1: 18, 2: 15, 3: 13, 4: 12}[level], bold=True,
                     color=(0, 0, 0), cjk=CJK_HEAD)
            if level == 1:
                h.alignment = WD_ALIGN_PARAGRAPH.CENTER
            if toc_done and level <= 2:
                add_bookmark(h, "toc_%d" % (bookmark_id - 1), bookmark_id)
                bookmark_id += 1
            i += 1
            continue
        m = re.match(r"^!\[(.*?)\]\((.*?)\)\s*$", s)
        if m:                                                     # image
            cap, path = m.group(1), m.group(2)
            full = os.path.normpath(os.path.join(base, path))
            par = doc.add_paragraph()
            par.alignment = WD_ALIGN_PARAGRAPH.CENTER
            if os.path.exists(full):
                par.add_run().add_picture(full, width=Cm(16.2))
            else:
                set_font(par.add_run("[缺图: %s]" % path), size=9, color=(200, 0, 0))
            if cap:
                c = doc.add_paragraph()
                c.alignment = WD_ALIGN_PARAGRAPH.CENTER
                c.paragraph_format.space_after = Pt(8)
                add_inline(c, cap, size=9)
            i += 1
            continue
        if s.startswith("|") and i + 1 < n and re.match(r"^\s*\|?\s*:?-{2,}", lines[i + 1]):   # table
            rows = [split_row(s)]
            i += 2
            while i < n and lines[i].strip().startswith("|"):
                rows.append(split_row(lines[i]))
                i += 1
            add_table(doc, rows)
            continue
        m = re.match(r"^(\s*)([-*]|\d+[.)])\s+(.*)$", line)
        if m:                                                     # list item
            ordered = m.group(2)[0].isdigit()
            par = doc.add_paragraph(style="List Number" if ordered else "List Bullet")
            if len(m.group(1)) >= 2:
                par.paragraph_format.left_indent = Cm(1.4)
            par.paragraph_format.space_after = Pt(2)
            add_inline(par, m.group(3))
            i += 1
            continue
        if s.startswith(">"):                                     # quote
            par = doc.add_paragraph()
            par.paragraph_format.left_indent = Cm(0.8)
            par.paragraph_format.space_after = Pt(4)
            add_inline(par, s.lstrip("> ").strip(), size=12)
            for r in par.runs:
                r.font.italic = True
            i += 1
            continue
        if re.match(r"^-{3,}$", s):
            i += 1
            continue
        # paragraph: merge following plain lines
        buf = [s]
        i += 1
        while i < n and lines[i].strip() and not re.match(r"^(#{1,4}\s|```|!\[|\||>|\s*([-*]|\d+[.)])\s)", lines[i]):
            buf.append(lines[i].strip())
            i += 1
        par = doc.add_paragraph()
        par.paragraph_format.first_line_indent = Cm(0.85)
        par.paragraph_format.space_after = Pt(4)
        par.paragraph_format.line_spacing = 1.25
        add_inline(par, "".join(buf))
    fill_static_toc(doc)
    set_metadata(doc, base)
    doc.save(docx_path)
    return docx_path


if __name__ == "__main__":
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    src = sys.argv[1] if len(sys.argv) > 1 else os.path.join(root, "report", "report.md")
    dst = sys.argv[2] if len(sys.argv) > 2 else os.path.join(root, "report", "report.docx")
    print("[md2docx] wrote", convert(src, dst))
