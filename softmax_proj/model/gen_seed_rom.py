#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
gen_seed_rom.py —— 由 golden_seed.seed_table() 生成 SEED_LUT 倒数种子 ROM（Verilog case 表）。

  python model/gen_seed_rom.py            # 生成 rtl/softmax_seed_rom.v + results/seed_rom.csv
  python model/gen_seed_rom.py --check    # 只核对现有 ROM 与 golden_seed 是否一致（回归里调用）

64 项 × 25 bit 归一化尾数种子：seed[idx] = floor(2^24 / m_up)，m_up = 0.5+(idx+1)/128。
上边缘取整保证 s_q*r0 ≤ 2^40（NR 的 delta = 2^24 - sr ≥ 0），与 RTL SEED_LUT=1 逐位一致。
"""
import argparse
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import golden_seed as gs  # noqa: E402

ROOT = os.path.dirname(HERE)
ROM_V = os.path.join(ROOT, "rtl", "softmax_seed_rom.v")
CSV = os.path.join(ROOT, "results", "seed_rom.csv")


def render():
    tab = gs.seed_table()
    L = []
    L.append("// ============================================================================")
    L.append("// softmax_seed_rom.v  -- AUTO-GENERATED, DO NOT EDIT")
    L.append("// generator: model/gen_seed_rom.py   source: golden_seed.seed_table() (64 entries)")
    L.append("//   seed[idx] = floor(2^24 / m_up) rounded DOWN to a multiple of 512, m_up = 0.5+(idx+1)/128")
    L.append("// Upper-edge floor guarantees s_q*r0 <= 2^40 so the NR delta = 2^24 - sr >= 0.")
    L.append("// The ROM stores seed-1: since seed is a multiple of 512 and k<=9,")
    L.append("//   rm0 = (seed-1) >> k == (seed>>k) - 1 = r0 - 1  (pure shift, no decrementer).")
    L.append("// idx = normalized mantissa bits (m in (0.5,1]); m==1 maps to idx 63 (seed=2^24).")
    L.append("// Pure combinational lookup; only instantiated when softmax_recip SEED_LUT=1.")
    L.append("// ============================================================================")
    L.append("module softmax_seed_rom (")
    L.append("    input  wire [5:0]  idx,")
    L.append("    (* rom_style = \"distributed\" *)")
    L.append("    output reg  [24:0] seed")
    L.append(");")
    L.append("    always @* begin")
    L.append("        case (idx)")
    for i, v in enumerate(tab):
        L.append("            6'd%-2d: seed = 25'd%d;" % (i, v - 1))
    L.append("            default: seed = 25'd16777215;")
    L.append("        endcase")
    L.append("    end")
    L.append("endmodule")
    return "\n".join(L) + "\n"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args()
    text = render()
    if a.check:
        with open(ROM_V, "r", encoding="utf-8") as f:
            cur = f.read()
        if cur != text:
            print("[gen_seed_rom] MISMATCH: rtl/softmax_seed_rom.v differs from golden_seed, regenerate it")
            sys.exit(1)
        print("[gen_seed_rom] OK: ROM matches golden_seed.seed_table (64 entries)")
        return
    with open(ROM_V, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    os.makedirs(os.path.dirname(CSV), exist_ok=True)
    tab = gs.seed_table()
    with open(CSV, "w", encoding="utf-8", newline="\n") as f:
        f.write("idx,m_lo,m_up,seed\n")
        for i, v in enumerate(tab):
            f.write("%d,%.6f,%.6f,%d\n" % (i, 0.5 + i / 128.0, 0.5 + (i + 1) / 128.0, v))
    print("[gen_seed_rom] wrote %s (64 x 25 bit = %d bit)" % (ROM_V, 64 * 25))


if __name__ == "__main__":
    main()
