#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
gen_v2_roms.py —— 由 model/golden_v2.py 自动生成并校验三张 v2 查找表 Verilog 文件：
  1) rtl/softmax_exp_lut_rom.v    : 95 项直查 Exp LUT (d = 0..94 -> Q0.16)
  2) rtl/softmax_recip_seed_rom.v : 64×16-bit 右端点向下取整至 256 倍数的 seed-1 高位表 (idx=0..63)
  3) rtl/softmax_nat_rom.v        : 256×26-bit 自然底分解表 e^(q/8) = 2^k * M (6b signed k + 20b M_frac)

用法：
  python model/gen_v2_roms.py           # 生成三张 Verilog ROM
  python model/gen_v2_roms.py --check   # 校验三张 ROM 与 golden_v2.py 完全一致
"""
import argparse
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import golden_v2 as g2  # noqa: E402

ROOT = os.path.dirname(HERE)
RTL_DIR = os.path.join(ROOT, "rtl")


def render_exp_lut_rom():
    L = [
        "// ============================================================================",
        "// softmax_exp_lut_rom.v -- AUTO-GENERATED, DO NOT EDIT",
        "// generator: model/gen_v2_roms.py   source: golden_v2.EXP_LUT",
        "//   e_q[d] = round(65536 * exp(-d/8)) for d = 0..94 (d >= 95 -> 0)",
        "//   Bit-exact with golden_model.exp_pla_int(h=0.125) over all d in [0, 255].",
        "// ============================================================================",
        "module softmax_exp_lut_rom (",
        "    input  wire [6:0]  d,",
        "    output reg  [16:0] e_q",
        ");",
        "    always @* begin",
        "        case (d)",
    ]
    for d, v in enumerate(g2.EXP_LUT):
        L.append("            7'd%-3d : e_q = 17'd%d;" % (d, v))
    L += [
        "            default: e_q = 17'd0;",
        "        endcase",
        "    end",
        "endmodule",
    ]
    return "\n".join(L) + "\n"


def render_recip_seed_rom():
    L = [
        "// ============================================================================",
        "// softmax_recip_seed_rom.v -- AUTO-GENERATED, DO NOT EDIT",
        "// generator: model/gen_v2_roms.py   source: golden_v2.RECIP_SEED_M1_HI16",
        "//   seed[idx] = floor((64 * 2^24) / (65 + idx)) rounded DOWN to a multiple of 256",
        "//   Low 8 bits of (seed[idx] - 1) are constantly 8'hFF, so this ROM stores only",
        "//   the upper 16 bits seed_hi = (seed[idx] - 1) >> 8 (64 x 16 = 1,024 bits).",
        "//   Since sh in [0, 8], ({seed_hi, 8'hFF} >> sh) == (seed[idx] >> sh) - 1 == r0 - 1,",
        "//   eliminating both the 24-bit decrementer and the extra R_SEED pipeline cycle.",
        "// ============================================================================",
        "module softmax_recip_seed_rom (",
        "    input  wire [5:0]  idx,",
        "    (* rom_style = \"distributed\" *)",
        "    output reg  [15:0] seed_hi",
        ");",
        "    always @* begin",
        "        case (idx)",
    ]
    for idx, v in enumerate(g2.RECIP_SEED_M1_HI16):
        L.append("            6'd%-2d  : seed_hi = 16'h%04x; // seed=%d" % (idx, v, g2.RECIP_SEED_LUT[idx]))
    L += [
        "            default: seed_hi = 16'h7fff;",
        "        endcase",
        "    end",
        "endmodule",
    ]
    return "\n".join(L) + "\n"


def render_nat_rom():
    L = [
        "// ============================================================================",
        "// softmax_nat_rom.v -- AUTO-GENERATED, DO NOT EDIT",
        "// generator: model/gen_v2_roms.py   source: golden_v2.NAT_K_LUT / NAT_M20_LUT",
        "//   For INT8 q = signed(addr) in [-128, 127], x = q / 8:",
        "//     e^(q/8) = 2^k * M,  k = floor((q/8)/ln2) in [-24, 22] (6-bit signed)",
        "//     M_q20 = round(M * 2^20) in [2^20, 2^21-1]; implicit MSB=1, store 20-bit frac",
        "//   Single 256x26-bit ROM shared between LOAD and OUT passes (never concurrent).",
        "// ============================================================================",
        "module softmax_nat_rom (",
        "    input  wire [7:0]        q,",
        "    output reg  signed [5:0] k,",
        "    output reg  [19:0]       m_frac",
        ");",
        "    always @* begin",
        "        case (q)",
    ]
    for addr in range(256):
        k = g2.NAT_K_LUT[addr]
        m_frac = g2.NAT_M20_LUT[addr] - (1 << 20)
        assert 0 <= m_frac < (1 << 20)
        k_u6 = k & 0x3F
        L.append("            8'h%02x  : begin k = 6'h%02x; m_frac = 20'h%05x; end // q=%4d, k=%3d, M20=%d" %
                 (addr, k_u6, m_frac, addr - 256 if addr >= 128 else addr, k, g2.NAT_M20_LUT[addr]))
    L += [
        "            default: begin k = 6'sd0; m_frac = 20'd0; end",
        "        endcase",
        "    end",
        "endmodule",
    ]
    return "\n".join(L) + "\n"


TARGETS = [
    ("softmax_exp_lut_rom.v", render_exp_lut_rom),
    ("softmax_recip_seed_rom.v", render_recip_seed_rom),
    ("softmax_nat_rom.v", render_nat_rom),
]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    a = ap.parse_args()
    for fname, fn in TARGETS:
        path = os.path.join(RTL_DIR, fname)
        text = fn()
        if a.check:
            if not os.path.exists(path):
                print("[gen_v2_roms] MISSING: %s" % path)
                sys.exit(1)
            with open(path, "r", encoding="utf-8") as f:
                cur = f.read()
            if cur != text:
                print("[gen_v2_roms] MISMATCH: %s differs from golden_v2.py" % path)
                sys.exit(1)
        else:
            with open(path, "w", encoding="utf-8", newline="\n") as f:
                f.write(text)
            print("[gen_v2_roms] wrote %s" % path)
    if a.check:
        print("[gen_v2_roms] OK: all 3 v2 ROMs match golden_v2.py (95 + 64x16b + 256 entries)")


if __name__ == "__main__":
    main()
