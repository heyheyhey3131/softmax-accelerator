#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
gen_pla_rom.py —— 由 golden_model.pla_coeffs() 生成 PLA 系数 ROM（Verilog case 表）。

  python model/gen_pla_rom.py            # 生成 rtl/softmax_pla_rom.v + results/pla_coeffs.csv
  python model/gen_pla_rom.py --check    # 只核对现有 ROM 文件与 golden 系数是否一致（回归里调用）

注意：b_q 是 t 域截距 e^{x0}（不是 x 域截距），与 golden 的 exp_pla_int 一致。
"""
import argparse
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import softmax_ref as ref  # noqa: E402

ROOT = os.path.dirname(HERE)
ROM_V = os.path.join(ROOT, "rtl", "softmax_pla_rom.v")
CSV = os.path.join(ROOT, "results", "pla_coeffs.csv")


def render():
    L = []
    L.append("// ============================================================================")
    L.append("// softmax_pla_rom.v  -- AUTO-GENERATED, DO NOT EDIT")
    L.append("// generator: model/gen_pla_rom.py   source: golden_model.pla_coeffs(h), domain [-16,0]")
    L.append("//   w = round((e^{x0+h}-e^{x0})/h * 2^16)   Q0.16 slope")
    L.append("//   b = round(e^{x0} * 2^16)               Q0.16 intercept in t-domain (= e^{x0})")
    L.append("// h code: 0:h=1 (16 seg)  1:h=0.5 (32 seg)  2:h=0.25 (64 seg)  3:h=0.125 (128 seg)")
    L.append("// Pure combinational lookup; the output register lives in softmax_exp_pla.")
    L.append("// When h is a constant (FIX_H), unused tables are trimmed by synthesis.")
    L.append("// ============================================================================")
    L.append("module softmax_pla_rom (")
    L.append("    input  wire [1:0]  h,")
    L.append("    input  wire [6:0]  idx,")
    L.append("    output reg  [15:0] w,")
    L.append("    output reg  [15:0] b")
    L.append(");")
    for hc in range(4):
        w_q, b_q, lo_q, h_q = ref.coeffs(hc)
        n = len(w_q)
        aw = n.bit_length() - 1
        assert max(w_q) < 65536 and max(b_q) < 65536 and min(w_q) >= 0 and min(b_q) >= 0
        L.append("")
        L.append("    // ---- h = %g : %d segments, lo_q=%d, h_q=%d (Q8.8) ----" % (ref.H_OF_CODE[hc], n, lo_q, h_q))
        L.append("    reg [31:0] d%d;" % hc)
        L.append("    always @* begin")
        L.append("        case (idx[%d:0])" % (aw - 1))
        for i in range(n):
            L.append("            %d'd%-3d: d%d = 32'h%04x_%04x;" % (aw, i, hc, int(w_q[i]), int(b_q[i])))
        L.append("            default: d%d = 32'h0000_0000;" % hc)
        L.append("        endcase")
        L.append("    end")
    L.append("")
    L.append("    always @* begin")
    L.append("        case (h)")
    for hc in range(4):
        L.append("            2'd%d: {w, b} = d%d;" % (hc, hc))
    L.append("            default: {w, b} = d1;")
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
            print("[gen_pla_rom] MISMATCH: rtl/softmax_pla_rom.v differs from golden coefficients, regenerate it")
            sys.exit(1)
        print("[gen_pla_rom] OK: ROM matches golden_model.pla_coeffs (240 entries)")
        return
    with open(ROM_V, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    os.makedirs(os.path.dirname(CSV), exist_ok=True)
    with open(CSV, "w", encoding="utf-8", newline="\n") as f:
        f.write("h,idx,x0,w_q,b_q\n")
        for hc in range(4):
            w_q, b_q, lo_q, h_q = ref.coeffs(hc)
            for i in range(len(w_q)):
                f.write("%g,%d,%g,%d,%d\n" % (ref.H_OF_CODE[hc], i, (lo_q + i * h_q) / 256.0, w_q[i], b_q[i]))
    bits = {ref.H_OF_CODE[hc]: len(ref.coeffs(hc)[0]) * 32 for hc in range(4)}
    print("[gen_pla_rom] wrote %s" % ROM_V)
    print("[gen_pla_rom] ROM bits per h:", bits, "total", sum(bits.values()))


if __name__ == "__main__":
    main()
