#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
md2docx.py —— 把 report/report.md 导出为 report/report.docx（python-docx）。

支持的 Markdown 子集：# 标题（1–4 级）、段落、**粗体**、`行内代码`、无序/有序列表、
管道表格、```代码块```、> 引用、![图题](相对路径) 图片（嵌入 PNG 并加图题）。

  python scripts/md2docx.py [report/report.md] [report/report.docx]
"""
import os
import re
import sys

from docx import Document
from docx.enum.table import WD_TABLE_ALIGNMENT
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Cm, Pt, RGBColor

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


def add_inline(par, text, size=10.5, bold=False):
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
    size = 9 if ncol <= 7 else (8 if ncol <= 10 else 7)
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
    line = line.strip()
    if line.startswith("|"):
        line = line[1:]
    if line.endswith("|"):
        line = line[:-1]
    return [c.strip() for c in line.split("|")]


def convert(md_path, docx_path):
    base = os.path.dirname(os.path.abspath(md_path))
    with open(md_path, "r", encoding="utf-8") as f:
        lines = f.read().splitlines()

    doc = Document()
    sec = doc.sections[0]
    sec.page_width, sec.page_height = Cm(21.0), Cm(29.7)
    sec.left_margin = sec.right_margin = Cm(2.2)
    sec.top_margin = sec.bottom_margin = Cm(2.2)
    st = doc.styles["Normal"]
    st.font.name = LATIN_FONT
    st.font.size = Pt(10.5)
    st.element.rPr.rFonts.set(qn("w:eastAsia"), CJK_FONT)

    i, n = 0, len(lines)
    fig_no = 0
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
            h = doc.add_heading(level=level)
            h.paragraph_format.space_before = Pt(12 if level <= 2 else 8)
            h.paragraph_format.space_after = Pt(6)
            set_font(h.add_run(m.group(2)), size={1: 18, 2: 15, 3: 12.5, 4: 11}[level], bold=True,
                     color=(0, 0, 0), cjk=CJK_HEAD)
            if level == 1:
                h.alignment = WD_ALIGN_PARAGRAPH.CENTER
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
            add_inline(par, s.lstrip("> ").strip(), size=10)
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
        par.paragraph_format.first_line_indent = Cm(0.74)
        par.paragraph_format.space_after = Pt(4)
        par.paragraph_format.line_spacing = 1.25
        add_inline(par, "".join(buf))
    doc.save(docx_path)
    return docx_path


if __name__ == "__main__":
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    src = sys.argv[1] if len(sys.argv) > 1 else os.path.join(root, "report", "report.md")
    dst = sys.argv[2] if len(sys.argv) > 2 else os.path.join(root, "report", "report.docx")
    print("[md2docx] wrote", convert(src, dst))
