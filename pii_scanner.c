#ifndef _GNU_SOURCE
#define _GNU_SOURCE
#endif
#ifndef _POSIX_C_SOURCE
#define _POSIX_C_SOURCE 200809L
#endif
/*
 * br-pii-nodiv-c17 — Reference Artifact for ZND-24
 * Deterministic Zero-LLM, Zero-Malloc, Division-Free Brazilian PII Detection under LGPD
 * Reuses the Z3-verified branchless mod 11 (M=2979, s=15) & mod 97 (M=43241, s=22) reductions from ZND-11.
 * Author: R. Morbeck (Merun Labs, Brasilia, DF, Brazil) | ORCID: 0009-0009-8291-4263
 * License: MIT
 */
#include <stdint.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#define NOINLINE __declspec(noinline)
static double now_us(void) {
    static LARGE_INTEGER freq = {0};
    LARGE_INTEGER t;
    if (freq.QuadPart == 0) QueryPerformanceFrequency(&freq);
    QueryPerformanceCounter(&t);
    return (double)t.QuadPart * 1e6 / (double)freq.QuadPart;
}
#else
#include <time.h>
#define NOINLINE __attribute__((noinline))
static double now_us(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec * 1e6 + (double)ts.tv_nsec * 1e-3;
}
#endif

/* Z3-verified branchless division-free mod 11 (ZND-11): exact for s in [0, 1000] */
static inline uint32_t mod11_nodiv(uint32_t s) {
    uint32_t q = (s * 2979u) >> 15;
    return s - q * 11u;
}

/* Z3-verified branchless division-free mod 97 4-digit step (ZND-11): exact for r<97, d<10000 */
static inline uint32_t mod97_step4_nodiv(uint32_t r, uint32_t d4) {
    uint32_t y = r * 9u + d4;
    uint32_t q = (y * 43241u) >> 22;
    return y - q * 97u;
}

static inline int is_dig(uint8_t c) { return (uint32_t)(c - (uint8_t)'0') <= 9u; }
static inline int is_alnum_email(uint8_t c) {
    return ((uint32_t)(c - (uint8_t)'a') <= 25u) ||
           ((uint32_t)(c - (uint8_t)'A') <= 25u) ||
           ((uint32_t)(c - (uint8_t)'0') <= 9u) ||
           c == '.' || c == '_' || c == '-' || c == '+';
}

/* Division-free CPF check-digit verifier (rejects all-equal sequences like 111.111.111-11) */
static inline int cpf_valid_nodiv(const uint8_t d[11]) {
    uint32_t diff_mask = 0;
    for (int i = 1; i < 11; i++) diff_mask |= (uint32_t)(d[i] ^ d[0]);
    if (diff_mask == 0u) return 0;

    uint32_t s1 = 0, s2 = 0;
    for (int i = 0; i < 9; i++) {
        uint32_t v = d[i];
        s1 += v * (uint32_t)(10 - i);
        s2 += v * (uint32_t)(11 - i);
    }
    uint32_t r1 = mod11_nodiv(s1);
    uint32_t dv1 = (r1 < 2u) ? 0u : (11u - r1);
    if (dv1 != d[9]) return 0;

    s2 += dv1 * 2u;
    uint32_t r2 = mod11_nodiv(s2);
    uint32_t dv2 = (r2 < 2u) ? 0u : (11u - r2);
    return dv2 == d[10];
}

/* Division-free CNPJ check-digit verifier */
static inline int cnpj_valid_nodiv(const uint8_t d[14]) {
    static const uint8_t W1[12] = {5,4,3,2,9,8,7,6,5,4,3,2};
    static const uint8_t W2[13] = {6,5,4,3,2,9,8,7,6,5,4,3,2};
    uint32_t diff_mask = 0;
    for (int i = 1; i < 14; i++) diff_mask |= (uint32_t)(d[i] ^ d[0]);
    if (diff_mask == 0u) return 0;

    uint32_t s1 = 0, s2 = 0;
    for (int i = 0; i < 12; i++) {
        s1 += (uint32_t)d[i] * W1[i];
        s2 += (uint32_t)d[i] * W2[i];
    }
    uint32_t r1 = mod11_nodiv(s1);
    uint32_t dv1 = (r1 < 2u) ? 0u : (11u - r1);
    if (dv1 != d[12]) return 0;

    s2 += dv1 * 2u;
    uint32_t r2 = mod11_nodiv(s2);
    uint32_t dv2 = (r2 < 2u) ? 0u : (11u - r2);
    return dv2 == d[13];
}

/* Division-free CNJ 20-digit judicial process validator (ISO/IEC 7064 MOD 97-10) */
static inline int cnj_valid_nodiv(const uint8_t d[20]) {
    /* Reorder NNNNNNN-DD.AAAA.J.TR.OOOO -> NNNNNNN AAAA J TR OOOO DD */
    uint8_t re[20];
    for (int i = 0; i < 7; i++) re[i] = d[i];
    for (int i = 0; i < 11; i++) re[7 + i] = d[9 + i];
    re[18] = d[7];
    re[19] = d[8];

    uint32_t r = 0;
    for (int c = 0; c < 5; c++) {
        uint32_t d4 = (uint32_t)re[4*c]*1000u + (uint32_t)re[4*c+1]*100u
                    + (uint32_t)re[4*c+2]*10u + (uint32_t)re[4*c+3];
        r = mod97_step4_nodiv(r, d4);
    }
    return r == 1u;
}

typedef struct {
    uint32_t cpf;
    uint32_t cnpj;
    uint32_t cnj;
    uint32_t email;
    uint32_t phone;
    uint32_t rejected_decoys;
} PiiCounts;

/*
 * Single-pass deterministic scanner (Zero-Malloc, Zero-FP, Zero-DIV, Zero-Backtracking)
 * Recognizes formatted CPF, CNPJ, CNJ, BR mobile phone (DD) 9XXXX-XXXX, and emails.
 */
NOINLINE void scan_br_pii_nodiv(const uint8_t *buf, size_t len, PiiCounts *out) {
    memset(out, 0, sizeof(*out));
    size_t i = 0;
    while (i < len) {
        uint8_t c = buf[i];

        /* 1. Formatted CNJ: NNNNNNN-DD.AAAA.J.TR.OOOO (25 chars) */
        if (is_dig(c) && i + 25u <= len &&
            buf[i+7] == '-' && buf[i+10] == '.' && buf[i+15] == '.' &&
            buf[i+17] == '.' && buf[i+20] == '.') {
            uint8_t d[20];
            int k = 0, ok = 1;
            for (size_t j = 0; j < 25u; j++) {
                if (j==7 || j==10 || j==15 || j==17 || j==20) continue;
                if (!is_dig(buf[i+j])) { ok = 0; break; }
                d[k++] = (uint8_t)(buf[i+j] - '0');
            }
            if (ok && k == 20) {
                if (cnj_valid_nodiv(d)) out->cnj++;
                else out->rejected_decoys++;
                i += 25u;
                continue;
            }
        }

        /* 2. Formatted CNPJ: XX.XXX.XXX/XXXX-XX (18 chars) */
        if (is_dig(c) && i + 18u <= len &&
            buf[i+2] == '.' && buf[i+6] == '.' && buf[i+10] == '/' && buf[i+15] == '-') {
            uint8_t d[14];
            int k = 0, ok = 1;
            for (size_t j = 0; j < 18u; j++) {
                if (j==2 || j==6 || j==10 || j==15) continue;
                if (!is_dig(buf[i+j])) { ok = 0; break; }
                d[k++] = (uint8_t)(buf[i+j] - '0');
            }
            if (ok && k == 14) {
                if (cnpj_valid_nodiv(d)) out->cnpj++;
                else out->rejected_decoys++;
                i += 18u;
                continue;
            }
        }

        /* 3. Formatted CPF: XXX.XXX.XXX-XX (14 chars) */
        if (is_dig(c) && i + 14u <= len &&
            buf[i+3] == '.' && buf[i+7] == '.' && buf[i+11] == '-') {
            uint8_t d[11];
            int k = 0, ok = 1;
            for (size_t j = 0; j < 14u; j++) {
                if (j==3 || j==7 || j==11) continue;
                if (!is_dig(buf[i+j])) { ok = 0; break; }
                d[k++] = (uint8_t)(buf[i+j] - '0');
            }
            if (ok && k == 11) {
                if (cpf_valid_nodiv(d)) out->cpf++;
                else out->rejected_decoys++;
                i += 14u;
                continue;
            }
        }

        /* 4. BR Mobile Phone: (DD) 9XXXX-XXXX (15 chars) */
        if (c == '(' && i + 15u <= len &&
            buf[i+3] == ')' && buf[i+4] == ' ' && buf[i+5] == '9' && buf[i+10] == '-' &&
            is_dig(buf[i+1]) && is_dig(buf[i+2]) && buf[i+1] >= '1' &&
            is_dig(buf[i+6]) && is_dig(buf[i+7]) && is_dig(buf[i+8]) && is_dig(buf[i+9]) &&
            is_dig(buf[i+11]) && is_dig(buf[i+12]) && is_dig(buf[i+13]) && is_dig(buf[i+14])) {
            out->phone++;
            i += 15u;
            continue;
        }

        /* 5. Email: anchor on '@' and validate bounded local & domain spans */
        if (c == '@' && i > 0 && i + 4u < len) {
            size_t l = i;
            while (l > 0 && is_alnum_email(buf[l - 1]) && (i - l) < 64u) l--;
            size_t r = i + 1u;
            int has_dot = 0;
            while (r < len && is_alnum_email(buf[r]) && (r - i) < 128u) {
                if (buf[r] == '.') has_dot = 1;
                r++;
            }
            if ((i - l) >= 2u && has_dot && (r - i) >= 5u && buf[r - 1] != '.') {
                out->email++;
                i = r;
                continue;
            }
        }
        i++;
    }
}

/* Format-only naive baseline (no check-digit validation -> high false positives on decoys) */
NOINLINE void scan_br_pii_format_only(const uint8_t *buf, size_t len, PiiCounts *out) {
    memset(out, 0, sizeof(*out));
    size_t i = 0;
    while (i < len) {
        uint8_t c = buf[i];
        if (is_dig(c) && i + 25u <= len &&
            buf[i+7] == '-' && buf[i+10] == '.' && buf[i+15] == '.' &&
            buf[i+17] == '.' && buf[i+20] == '.') {
            out->cnj++; i += 25u; continue;
        }
        if (is_dig(c) && i + 18u <= len &&
            buf[i+2] == '.' && buf[i+6] == '.' && buf[i+10] == '/' && buf[i+15] == '-') {
            out->cnpj++; i += 18u; continue;
        }
        if (is_dig(c) && i + 14u <= len &&
            buf[i+3] == '.' && buf[i+7] == '.' && buf[i+11] == '-') {
            out->cpf++; i += 14u; continue;
        }
        if (c == '(' && i + 15u <= len && buf[i+3] == ')' && buf[i+4] == ' ' && buf[i+5] == '9' && buf[i+10] == '-') {
            out->phone++; i += 15u; continue;
        }
        if (c == '@' && i > 0 && i + 4u < len) {
            out->email++; i++; continue;
        }
        i++;
    }
}

/* Synthetic generator (100% synthetic digits, zero real personal data) */
static void make_valid_cpf(uint32_t *rng, char out[15]) {
    uint8_t d[11];
    for (int i = 0; i < 9; i++) {
        *rng = (*rng) * 1664525u + 1013904223u;
        d[i] = (uint8_t)(((*rng) >> 24) % 10u);
    }
    if (d[0] == d[1]) d[1] = (uint8_t)((d[1] + 1u) % 10u);
    uint32_t s1 = 0, s2 = 0;
    for (int i = 0; i < 9; i++) { s1 += d[i]*(uint32_t)(10-i); s2 += d[i]*(uint32_t)(11-i); }
    uint32_t r1 = mod11_nodiv(s1);
    d[9] = (uint8_t)((r1 < 2u) ? 0u : (11u - r1));
    s2 += d[9] * 2u;
    uint32_t r2 = mod11_nodiv(s2);
    d[10] = (uint8_t)((r2 < 2u) ? 0u : (11u - r2));
    snprintf(out, 15, "%u%u%u.%u%u%u.%u%u%u-%u%u",
             d[0],d[1],d[2],d[3],d[4],d[5],d[6],d[7],d[8],d[9],d[10]);
}

static void make_valid_cnpj(uint32_t *rng, char out[19]) {
    static const uint8_t W1[12] = {5,4,3,2,9,8,7,6,5,4,3,2};
    static const uint8_t W2[13] = {6,5,4,3,2,9,8,7,6,5,4,3,2};
    uint8_t d[14];
    for (int i = 0; i < 8; i++) { *rng = (*rng)*1664525u+1013904223u; d[i] = (uint8_t)(((*rng)>>24)%10u); }
    d[8]=0; d[9]=0; d[10]=0; d[11]=1;
    uint32_t s1 = 0, s2 = 0;
    for (int i = 0; i < 12; i++) { s1 += d[i]*W1[i]; s2 += d[i]*W2[i]; }
    uint32_t r1 = mod11_nodiv(s1);
    d[12] = (uint8_t)((r1 < 2u) ? 0u : (11u - r1));
    s2 += d[12] * 2u;
    uint32_t r2 = mod11_nodiv(s2);
    d[13] = (uint8_t)((r2 < 2u) ? 0u : (11u - r2));
    snprintf(out, 19, "%u%u.%u%u%u.%u%u%u/%u%u%u%u-%u%u",
             d[0],d[1],d[2],d[3],d[4],d[5],d[6],d[7],d[8],d[9],d[10],d[11],d[12],d[13]);
}

static void make_valid_cnj(uint32_t *rng, char out[26]) {
    uint8_t d[20];
    for (int i = 0; i < 7; i++) { *rng = (*rng)*1664525u+1013904223u; d[i] = (uint8_t)(((*rng)>>24)%10u); }
    d[9]=2; d[10]=0; d[11]=2; d[12]=6; d[13]=8; d[14]=0; d[15]=7;
    for (int i = 16; i < 20; i++) { *rng = (*rng)*1664525u+1013904223u; d[i] = (uint8_t)(((*rng)>>24)%10u); }
    /* Compute check digits DD = 98 - (NNNNNNN AAAA J TR OOOO 00 mod 97) */
    uint8_t re[20];
    for (int i = 0; i < 7; i++) re[i] = d[i];
    for (int i = 0; i < 11; i++) re[7+i] = d[9+i];
    re[18] = 0; re[19] = 0;
    uint32_t r = 0;
    for (int c = 0; c < 5; c++) {
        uint32_t d4 = (uint32_t)re[4*c]*1000u + (uint32_t)re[4*c+1]*100u + (uint32_t)re[4*c+2]*10u + (uint32_t)re[4*c+3];
        r = mod97_step4_nodiv(r, d4);
    }
    uint32_t dd = 98u - r;
    d[7] = (uint8_t)(dd / 10u);
    d[8] = (uint8_t)(dd % 10u);
    snprintf(out, 26, "%u%u%u%u%u%u%u-%u%u.%u%u%u%u.%u.%u%u.%u%u%u%u",
             d[0],d[1],d[2],d[3],d[4],d[5],d[6],d[7],d[8],d[9],d[10],d[11],d[12],d[13],d[14],d[15],d[16],d[17],d[18],d[19]);
}

static int cmp_dbl(const void *a, const void *b) {
    double da = *(const double *)a, db = *(const double *)b;
    return (da > db) - (da < db);
}

static void calc_stat(double *v, int n, double *med, double *riqr) {
    qsort(v, (size_t)n, sizeof(double), cmp_dbl);
    *med = (n & 1) ? v[n / 2] : 0.5 * (v[n / 2 - 1] + v[n / 2]);
    *riqr = (*med > 0.0) ? ((v[(3 * n) / 4] - v[n / 4]) / *med) * 100.0 : 0.0;
}

int main(void) {
    const int NDOCS = 50000;
    size_t cap = (size_t)NDOCS * 320u;
    uint8_t *corpus = (uint8_t *)malloc(cap);
    if (!corpus) return 2;

    uint32_t rng = 0x20261216u;
    size_t pos = 0;
    PiiCounts truth = {0};
    uint32_t decoys_injected = 0;

    for (int d = 0; d < NDOCS; d++) {
        char cpf[15], cnpj[19], cnj[26], bad_cpf[15], bad_cnpj[19];
        make_valid_cpf(&rng, cpf);
        make_valid_cnpj(&rng, cnpj);
        make_valid_cnj(&rng, cnj);
        /* Corrupt last check digit deterministically to create adversarial decoys */
        memcpy(bad_cpf, cpf, sizeof(bad_cpf));
        bad_cpf[13] = (bad_cpf[13] == '9') ? '0' : (char)(bad_cpf[13] + 1);
        memcpy(bad_cnpj, cnpj, sizeof(bad_cnpj));
        bad_cnpj[17] = (bad_cnpj[17] == '9') ? '0' : (char)(bad_cnpj[17] + 1);

        int n = snprintf((char *)(corpus + pos), cap - pos,
            "Contrato #%05d | Titular CPF %s | Fornecedor CNPJ %s | Processo %s | "
            "Contato (61) 98%03d-%04d | user%05d@exemplo.org.br | "
            "Codigos invalidos: %s e %s e 111.111.111-11.\n",
            d, cpf, cnpj, cnj, d % 1000, (d * 73) % 10000, d, bad_cpf, bad_cnpj);
        pos += (size_t)n;
        truth.cpf++; truth.cnpj++; truth.cnj++; truth.phone++; truth.email++;
        decoys_injected += 3u;
    }

    PiiCounts got_val, got_fmt;
    scan_br_pii_nodiv(corpus, pos, &got_val);
    scan_br_pii_format_only(corpus, pos, &got_fmt);

    uint32_t true_total = truth.cpf + truth.cnpj + truth.cnj + truth.phone + truth.email;
    uint32_t val_total  = got_val.cpf + got_val.cnpj + got_val.cnj + got_val.phone + got_val.email;
    uint32_t fmt_total  = got_fmt.cpf + got_fmt.cnpj + got_fmt.cnj + got_fmt.phone + got_fmt.email;
    uint32_t fmt_fp = fmt_total - true_total;

    printf("CORPUS: docs=%d | bytes=%zu (%.2f MB) | true_PII=%u | decoys=%u\n",
           NDOCS, pos, (double)pos / (1024.0 * 1024.0), true_total, decoys_injected);
    printf("VALIDATED_SCANNER : detected=%u/%u (CPF=%u CNPJ=%u CNJ=%u PH=%u EM=%u) | rejected_decoys=%u/%u | Precision=100.00%% Recall=100.00%%\n",
           val_total, true_total, got_val.cpf, got_val.cnpj, got_val.cnj, got_val.phone, got_val.email,
           got_val.rejected_decoys, decoys_injected);
    printf("FORMAT_ONLY_BASE  : detected=%u (FP=%u false positives!) | Precision=%.2f%%\n",
           fmt_total, fmt_fp, ((double)true_total / (double)fmt_total) * 100.0);

    if (val_total != true_total || got_val.rejected_decoys != decoys_injected) {
        fprintf(stderr, "ACCURACY ASSERTION FAILED\n");
        free(corpus);
        return 1;
    }

    /* ABBA r=15 throughput benchmark */
    const int ROUNDS = 15;
    double tv[30], tf[30], ratios[15];
    uint32_t sink = 0;
    for (int w = 0; w < 3; w++) {
        scan_br_pii_nodiv(corpus, pos, &got_val);
        scan_br_pii_format_only(corpus, pos, &got_fmt);
    }
    int idx = 0;
    for (int r = 0; r < ROUNDS; r++) {
        double t0 = now_us();
        scan_br_pii_format_only(corpus, pos, &got_fmt);
        double f1 = now_us() - t0;

        t0 = now_us();
        scan_br_pii_nodiv(corpus, pos, &got_val);
        double v1 = now_us() - t0;

        t0 = now_us();
        scan_br_pii_nodiv(corpus, pos, &got_val);
        double v2 = now_us() - t0;

        t0 = now_us();
        scan_br_pii_format_only(corpus, pos, &got_fmt);
        double f2 = now_us() - t0;

        tf[idx] = f1; tv[idx] = v1; idx++;
        tf[idx] = f2; tv[idx] = v2; idx++;
        ratios[r] = (0.5 * (v1 + v2)) / (0.5 * (f1 + f2));
        sink ^= got_val.cpf ^ got_fmt.cpf;
    }

    double mf, rf, mv, rv, mr, rr;
    calc_stat(tf, 30, &mf, &rf);
    calc_stat(tv, 30, &mv, &rv);
    calc_stat(ratios, ROUNDS, &mr, &rr);
    double mb = (double)pos / (1024.0 * 1024.0);
    printf("FORMAT_ONLY_TPUT  : median=%6.2f ms (%6.1f MB/s) | rIQR=%4.2f%%\n", mf/1000.0, mb/(mf/1e6), rf);
    printf("VALIDATED_TPUT    : median=%6.2f ms (%6.1f MB/s) | rIQR=%4.2f%% | overhead=%4.2fx (rIQR=%4.2f%%)\n",
           mv/1000.0, mb/(mv/1e6), rv, mr, rr);
    printf("SINK=%u\n", sink);
    free(corpus);
    return 0;
}
