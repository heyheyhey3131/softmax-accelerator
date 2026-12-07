/*
 * cpu_kernels.c -- Hand-optimised single-thread native C (-O3 -march=native)
 *                  baselines for softmax_proj_combined.
 *
 * All fixed-point kernels take their ROM tables directly from model/golden_v2.py
 * at call time and are bit-exact verified against golden_v2 in baseline_cpu.py.
 */
#include <stdint.h>
#include <math.h>

#ifdef _WIN32
#define API __declspec(dllexport)
#else
#define API
#endif

static inline uint32_t recip_seed_c(uint32_t s_q, int iters, const uint32_t *seed_lut) {
    if (s_q < 65536u) s_q = 65536u;
    int p = 31 - __builtin_clz(s_q);         /* floor(log2(s_q)) in [16, 24] */
    int sh = p - 16;
    uint32_t idx = (s_q >> (p - 6)) & 63u;
    uint64_t r = (uint64_t)(seed_lut[idx] >> sh);
    uint64_t s = (uint64_t)s_q;
    for (int it = 0; it < iters; ++it) {
        uint64_t sr = (s * r) >> 16;
        uint64_t delta = (2ULL << 24) - sr;
        r = (r * delta) >> 24;
    }
    return (uint32_t)r;
}

/* Native C -O3 FP32 safe softmax */
API void c_fp32_softmax(const float * restrict x, float * restrict out, int batch, int n) {
    for (int b = 0; b < batch; ++b) {
        const float *row = x + (size_t)b * (size_t)n;
        float *orow = out + (size_t)b * (size_t)n;
        float m = row[0];
        for (int j = 1; j < n; ++j) {
            if (row[j] > m) m = row[j];
        }
        float s = 0.0f;
        for (int j = 0; j < n; ++j) {
            float e = expf(row[j] - m);
            orow[j] = e;
            s += e;
        }
        float inv = 1.0f / s;
        for (int j = 0; j < n; ++j) {
            orow[j] *= inv;
        }
    }
}

/* Native C -O3 bit-exact v2 Direct 95-LUT + 64x16b Seed NR */
API void c_v2_dlut_int(const int8_t * restrict q, uint8_t * restrict out,
                       int batch, int n, int iters,
                       const uint32_t * restrict exp_lut,
                       const uint32_t * restrict seed_lut) {
    uint32_t ebuf[256];
    for (int b = 0; b < batch; ++b) {
        const int8_t *row = q + (size_t)b * (size_t)n;
        uint8_t *orow = out + (size_t)b * (size_t)n;
        int32_t mx = (int32_t)row[0];
        for (int j = 1; j < n; ++j) {
            int32_t v = (int32_t)row[j];
            if (v > mx) mx = v;
        }
        uint32_t acc = 0;
        for (int j = 0; j < n; ++j) {
            uint32_t d = (uint32_t)(mx - (int32_t)row[j]);
            uint32_t eq = exp_lut[d];
            ebuf[j] = eq;
            acc += eq;
        }
        uint64_t r = (uint64_t)recip_seed_c(acc, iters, seed_lut);
        for (int j = 0; j < n; ++j) {
            uint64_t y = ((uint64_t)ebuf[j] * r + (1ULL << 31)) >> 32;
            orow[j] = (y > 255ULL) ? 255u : (uint8_t)y;
        }
    }
}

/* Native C -O3 bit-exact v2 Natural-Base Online (e^(q/8) = 2^k * M) + Seed NR */
API void c_v2_nat_int(const int8_t * restrict q, uint8_t * restrict out,
                      int batch, int n, int iters,
                      const int32_t * restrict nat_k,
                      const uint32_t * restrict nat_m20,
                      const uint32_t * restrict seed_lut) {
    for (int b = 0; b < batch; ++b) {
        const int8_t *row = q + (size_t)b * (size_t)n;
        uint8_t *orow = out + (size_t)b * (size_t)n;
        uint8_t u0 = (uint8_t)row[0];
        int32_t k_max = nat_k[u0];
        uint32_t s20 = nat_m20[u0];
        for (int j = 1; j < n; ++j) {
            uint8_t uj = (uint8_t)row[j];
            int32_t kj = nat_k[uj];
            uint32_t mj = nat_m20[uj];
            int32_t up = kj - k_max;
            if (up > 0) {
                s20 = ((up >= 29) ? 0u : (s20 >> up)) + mj;
                k_max = kj;
            } else {
                int32_t dn = -up;
                s20 += (dn >= 21) ? 0u : (mj >> dn);
            }
        }
        uint64_t r = (uint64_t)recip_seed_c(s20 >> 4, iters, seed_lut);
        for (int j = 0; j < n; ++j) {
            uint8_t uj = (uint8_t)row[j];
            int32_t kd = k_max - nat_k[uj];
            uint32_t eq = (kd >= 17) ? 0u : ((nat_m20[uj] >> 4) >> kd);
            uint64_t y = ((uint64_t)eq * r + (1ULL << 31)) >> 32;
            orow[j] = (y > 255ULL) ? 255u : (uint8_t)y;
        }
    }
}
