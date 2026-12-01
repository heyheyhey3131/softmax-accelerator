# -*- coding: utf-8 -*-
"""Script-side changes for the online bonus: regression group, synthesis variant, tables."""
import io
import os

ROOT = r"D:\Agent_Projects\xyf_final_proj\softmax_proj"


def patch(rel, pairs, enc="utf-8"):
    p = os.path.join(ROOT, rel)
    s = io.open(p, encoding=enc).read()
    for old, new in pairs:
        assert s.count(old) == 1, (rel, old[:70], s.count(old))
        s = s.replace(old, new)
    io.open(p, "w", encoding=enc, newline="\n").write(s)


patch(r"scripts\run_regression.py", [
("""    if a.groups:
        want = set(a.groups.split(","))""",
 """    groups.append(dict(name="online", generics=["EN_ONLINE=1"],
                       gen=lambda p, fid: gv.gen_online_group(p, a.trials_online, fid)))
    if a.groups:
        want = set(a.groups.split(","))"""),
("""        elif toks[0] == "iexp":
            kv = dict(t.split("=") for t in toks[1:])
            g["cover"]["iexp_z"] = (int(kv["z_hit"]), int(kv["z_total"]))""",
 """        elif toks[0] == "iexp":
            kv = dict(t.split("=") for t in toks[1:])
            g["cover"]["iexp_z"] = (int(kv["z_hit"]), int(kv["z_total"]))
        elif toks[0] == "online":
            for t in toks[1:]:
                k, v = t.split("=")
                g["cover"]["online_" + k] = int(v)"""),
("""        xr = rc["x"].astype(np.float64) / gm.S_IN
        p = gm.softmax_fp32(xr)
""", """        p = ref.fp_reference(rc["x"], rc["mode"])       # base-e softmax; base-2 for the online route
"""),
("""def cfg_label(mode, hcode, iters):
    return ("PLA h=%g" % ref.H_OF_CODE[hcode] if mode == 0 else "i-exp") + ", iters=%d" % iters
""", """def row_label(r):
    name = {"pla": "PLA h=%s" % r["h"], "iexp": "i-exp", "online2": "online base-2（参照为 base-2 softmax）"}[r["mode"]]
    return "%s, iters=%d" % (name, r["iters"])


ROUTE_CN = {0: "PLA", 1: "i-exp", 3: "online(base-2)"}
"""),
("""    ap.add_argument("--trials-variant", type=int, default=200)""",
 """    ap.add_argument("--trials-variant", type=int, default=200)
    ap.add_argument("--trials-online", type=int, default=1000, help="trials of the bonus online-softmax group")"""),
("""        a.trials_default, a.trials_other, a.trials_mixed, a.trials_variant = 40, 10, 60, 8""",
 """        a.trials_default, a.trials_other, a.trials_mixed, a.trials_variant, a.trials_online = 40, 10, 60, 8, 16"""),
("""            else:
                cover[k] = cover.get(k, 0) + v
""", """            elif k == "online_renorm_max_shift":
                cover[k] = max(cover.get(k, 0), v)
            else:
                cover[k] = cover.get(k, 0) + v
"""),
("""                  ("nr_checks", "NR 收敛断言检查次数")):""",
 """                  ("nr_checks", "NR 收敛断言检查次数"),
                  ("online_renorm_events", "online 模式 renorm（右移重归一）事件数"),
                  ("online_renorm_max_shift", "online 模式单次 renorm 的最大移位量")):"""),
("""                       [["PLA" if c["mode"] == 0 else "i-exp", c["iters"], c["len"],""",
 """                       [[ROUTE_CN.get(c["mode"], c["mode"]), c["iters"], c["len"],"""),
("""                       [[cfg_label(0 if r["mode"] == "pla" else 1, {1.0: 0, 0.5: 1, 0.25: 2, 0.125: 3}.get(r["h"], 1), r["iters"]),
                         r["n"],""", """                       [[row_label(r),
                         r["n"],"""),
])

patch(r"scripts\run_synth.py", [
("""    # LUT-only builds (no DSP48) for an apples-to-apples PLA vs i-exp area comparison""",
 """    # bonus: main design + online single-pass base-2 softmax (cfg_mode = 3)
    "full_online": (5.0, ["EN_ONLINE=1"], -1, "主设计 + online 单 pass base-2 softmax（加分项，cfg_mode=3）"),
    # LUT-only builds (no DSP48) for an apples-to-apples PLA vs i-exp area comparison"""),
])

patch(r"scripts\make_tables.py", [
("""    for mode, name in ((0, "PLA"), (1, "i-exp")):
        for n in N_LIST:
            c = cyc.get((mode, 4, n))
            if not c:
                continue
            cycles, period = int(c["cyc_min"]), int(c["per_min"])
            eps = F_CLK * n / period
            ops = eps * OPS_PER_ELEM
            wl = "%s_n%d" % ("pla" if mode == 0 else "iexp", n)""",
 """    p_tot_full, p_dyn_full = p_tot, p_dyn
    for mode, name in ((0, "PLA"), (1, "i-exp"), (3, "online(base-2)")):
        if mode == 3:                       # bonus route: power of the EN_ONLINE build
            if "full_online" not in syn:
                continue
            p_tot, p_dyn = fnum(syn["full_online"]["p_total_w"]), fnum(syn["full_online"]["p_dynamic_w"])
        else:
            p_tot, p_dyn = p_tot_full, p_dyn_full
        for n in N_LIST:
            c = cyc.get((mode, 4, n))
            if not c:
                continue
            cycles, period = int(c["cyc_min"]), int(c["per_min"])
            eps = F_CLK * n / period
            ops = eps * OPS_PER_ELEM
            wl = "%s_n%d" % ({0: "pla", 1: "iexp", 3: "online"}[mode], n)"""),
("""    metrics["rows"] = rows
""", """    p_tot, p_dyn = p_tot_full, p_dyn_full
    metrics["rows"] = rows
"""),
("""          "- GOPS = elem/s × %d / 1e9（sub、exp、add、mul；倒数摊到整向量）。\\n" % OPS_PER_ELEM,""",
 """          "- GOPS = elem/s × %d / 1e9（sub、exp、add、mul；倒数摊到整向量）。online(base-2) 行为加分项，功耗取 full_online 变体。\\n" % OPS_PER_ELEM,"""),
])
print("script patches applied (run_regression, run_synth, make_tables)")
