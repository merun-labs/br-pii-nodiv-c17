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

/* Z3-verified branchless division-free mod 11 (ZND-11): exact for s in [0, 32767]
 * (covers numeric CPF/CNPJ <= 585 AND Alphanumeric CNPJ IN RFB 2.229/2024 max s = 2,622). */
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
static inline int is_cnpj_base_char(uint8_t c) {
    return ((uint32_t)(c - (uint8_t)'0') <= 9u) || ((uint32_t)(c - (uint8_t)'A') <= 25u);
}
static inline int is_alnum(uint8_t c) {
    return ((uint32_t)(c - (uint8_t)'0') <= 9u) ||
           ((uint32_t)(c - (uint8_t)'A') <= 25u) ||
           ((uint32_t)(c - (uint8_t)'a') <= 25u);
}
static inline int is_alnum_email(uint8_t c) {
    return ((uint32_t)(c - (uint8_t)'a') <= 25u) ||
           ((uint32_t)(c - (uint8_t)'A') <= 25u) ||
           ((uint32_t)(c - (uint8_t)'0') <= 9u) ||
           c == '.' || c == '_' || c == '-' || c == '+';
}

/* O(1) lookup table for all 67 active Anatel Brazilian DDD area codes (rejects 10, 20, 23, 25, etc.) */
static inline int is_valid_br_ddd(uint8_t d1, uint8_t d2) {
    static const uint8_t VALID_DDD[100] = {
        /*00..09*/ 0,0,0,0,0,0,0,0,0,0,
        /*10..19*/ 0,1,1,1,1,1,1,1,1,1,
        /*20..29*/ 0,1,1,0,1,0,0,1,1,0,
        /*30..39*/ 0,1,1,1,1,1,0,1,1,0,
        /*40..49*/ 0,1,1,1,1,1,1,1,1,1,
        /*50..59*/ 0,1,0,1,1,1,0,0,0,0,
        /*60..69*/ 0,1,1,1,1,1,1,1,1,1,
        /*70..79*/ 0,1,0,1,1,1,0,1,0,1,
        /*80..89*/ 0,1,1,1,1,1,1,1,1,1,
        /*90..99*/ 0,1,1,1,1,1,1,1,1,1
    };
    if (!is_dig(d1) || !is_dig(d2)) return 0;
    return VALID_DDD[(d1 - '0') * 10u + (d2 - '0')];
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

        int left_ok = (i == 0u) || !is_alnum(buf[i - 1u]);

        /* 1. Formatted CNJ: NNNNNNN-DD.AAAA.J.TR.OOOO (25 chars, word-bounded) */
        if (left_ok && is_dig(c) && i + 25u <= len &&
            (i + 25u == len || !is_alnum(buf[i + 25u])) &&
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

        /* 2. Formatted CNPJ (Numeric + Alphanumeric IN RFB 2.229/2024): XX.XXX.XXX/XXXX-DD (18 chars, word-bounded) */
        if (left_ok && is_cnpj_base_char(c) && i + 18u <= len &&
            (i + 18u == len || !is_alnum(buf[i + 18u])) &&
            buf[i+2] == '.' && buf[i+6] == '.' && buf[i+10] == '/' && buf[i+15] == '-') {
            uint8_t d[14];
            int k = 0, ok = 1;
            for (size_t j = 0; j < 18u; j++) {
                if (j==2 || j==6 || j==10 || j==15) continue;
                if (k < 12) {
                    if (!is_cnpj_base_char(buf[i+j])) { ok = 0; break; }
                    d[k++] = (uint8_t)(buf[i+j] - 48u);
                } else {
                    if (!is_dig(buf[i+j])) { ok = 0; break; }
                    d[k++] = (uint8_t)(buf[i+j] - '0');
                }
            }
            if (ok && k == 14) {
                if (cnpj_valid_nodiv(d)) out->cnpj++;
                else out->rejected_decoys++;
                i += 18u;
                continue;
            }
        }

        /* 3. Formatted CPF: XXX.XXX.XXX-XX (14 chars, word-bounded) */
        if (left_ok && is_dig(c) && i + 14u <= len &&
            (i + 14u == len || !is_alnum(buf[i + 14u])) &&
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

        /* 4. BR Mobile Phone: (DD) 9XXXX-XXXX (15 chars, official 67 Anatel DDDs) */
        if (c == '(' && i + 15u <= len &&
            (i + 15u == len || !is_dig(buf[i + 15u])) &&
            buf[i+3] == ')' && buf[i+4] == ' ' && buf[i+5] == '9' && buf[i+10] == '-' &&
            is_valid_br_ddd(buf[i+1], buf[i+2]) &&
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
        if (is_cnpj_base_char(c) && i + 18u <= len &&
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
    out[0]=(char)('0'+d[0]); out[1]=(char)('0'+d[1]); out[2]=(char)('0'+d[2]); out[3]='.';
    out[4]=(char)('0'+d[3]); out[5]=(char)('0'+d[4]); out[6]=(char)('0'+d[5]); out[7]='.';
    out[8]=(char)('0'+d[6]); out[9]=(char)('0'+d[7]); out[10]=(char)('0'+d[8]); out[11]='-';
    out[12]=(char)('0'+d[9]); out[13]=(char)('0'+d[10]); out[14]='\0';
}

static void make_valid_cnpj(uint32_t *rng, int alnum, char out[19]) {
    static const uint8_t W1[12] = {5,4,3,2,9,8,7,6,5,4,3,2};
    static const uint8_t W2[13] = {6,5,4,3,2,9,8,7,6,5,4,3,2};
    static const char ALPH[37] = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    char ch[12];
    uint8_t d[14];
    for (int i = 0; i < 8; i++) {
        *rng = (*rng)*1664525u + 1013904223u;
        ch[i] = alnum ? ALPH[((*rng) >> 24) % 36u] : (char)('0' + (((*rng) >> 24) % 10u));
        d[i] = (uint8_t)((unsigned char)ch[i] - 48u);
    }
    ch[8]='0'; ch[9]='0'; ch[10]='0'; ch[11]=alnum ? 'A' : '1';
    for (int i = 8; i < 12; i++) d[i] = (uint8_t)((unsigned char)ch[i] - 48u);
    uint32_t s1 = 0, s2 = 0;
    for (int i = 0; i < 12; i++) { s1 += d[i]*W1[i]; s2 += d[i]*W2[i]; }
    uint32_t r1 = mod11_nodiv(s1);
    d[12] = (uint8_t)((r1 < 2u) ? 0u : (11u - r1));
    s2 += d[12] * 2u;
    uint32_t r2 = mod11_nodiv(s2);
    d[13] = (uint8_t)((r2 < 2u) ? 0u : (11u - r2));
    out[0]=ch[0]; out[1]=ch[1]; out[2]='.'; out[3]=ch[2]; out[4]=ch[3]; out[5]=ch[4]; out[6]='.';
    out[7]=ch[5]; out[8]=ch[6]; out[9]=ch[7]; out[10]='/'; out[11]=ch[8]; out[12]=ch[9];
    out[13]=ch[10]; out[14]=ch[11]; out[15]='-'; out[16]=(char)('0'+d[12]); out[17]=(char)('0'+d[13]); out[18]='\0';
}

static void make_valid_cnj(uint32_t *rng, char out[26]) {
    uint8_t d[20];
    for (int i = 0; i < 7; i++) { *rng = (*rng)*1664525u+1013904223u; d[i] = (uint8_t)(((*rng)>>24)%10u); }
    d[9]=2; d[10]=0; d[11]=2; d[12]=6; d[13]=8; d[14]=0; d[15]=7;
    for (int i = 16; i < 20; i++) { *rng = (*rng)*1664525u+1013904223u; d[i] = (uint8_t)(((*rng)>>24)%10u); }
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
    out[0]=(char)('0'+d[0]); out[1]=(char)('0'+d[1]); out[2]=(char)('0'+d[2]); out[3]=(char)('0'+d[3]);
    out[4]=(char)('0'+d[4]); out[5]=(char)('0'+d[5]); out[6]=(char)('0'+d[6]); out[7]='-';
    out[8]=(char)('0'+d[7]); out[9]=(char)('0'+d[8]); out[10]='.'; out[11]=(char)('0'+d[9]);
    out[12]=(char)('0'+d[10]); out[13]=(char)('0'+d[11]); out[14]=(char)('0'+d[12]); out[15]='.';
    out[16]=(char)('0'+d[13]); out[17]='.'; out[18]=(char)('0'+d[14]); out[19]=(char)('0'+d[15]); out[20]='.';
    out[21]=(char)('0'+d[16]); out[22]=(char)('0'+d[17]); out[23]=(char)('0'+d[18]); out[24]=(char)('0'+d[19]); out[25]='\0';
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

    /* Edge-case adversarial regression check (word boundaries, invalid DDDs 10/20, Alphanumeric CNPJ RFB example) */
    {
        const char *edge = "CNPJ alfa oficial 12.ABC.345/01DE-35 | invalido 12.ABC.345/01DE-36 | "
                           "CPF colado 1529.982.247-251 | DDD invalido (10) 98765-4321 e (20) 98765-4321.";
        PiiCounts ec;
        scan_br_pii_nodiv((const uint8_t *)edge, strlen(edge), &ec);
        if (ec.cnpj != 1u || ec.rejected_decoys != 1u || ec.cpf != 0u || ec.phone != 0u) {
            fprintf(stderr, "EDGE_CASE FAIL: cnpj=%u rej=%u cpf=%u phone=%u\n", ec.cnpj, ec.rejected_decoys, ec.cpf, ec.phone);
            free(corpus);
            return 1;
        }
        printf("EDGE_CASE_UNIT_TEST: PASS (Alnum CNPJ 12.ABC.345/01DE-35=1, bad_alnum_rej=1, embedded_CPF=0, bad_DDD_10_20=0)\n");
    }

    for (int d = 0; d < NDOCS; d++) {
        char cpf[15], cnpj[19], cnj[26], bad_cpf[15], bad_cnpj[19];
        make_valid_cpf(&rng, cpf);
        make_valid_cnpj(&rng, (d & 1), cnpj); /* 50% numeric + 50% alphanumeric CNPJ (IN RFB 2.229/2024) */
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
    uint32_t tp_val = (got_val.cpf < truth.cpf ? got_val.cpf : truth.cpf)
                    + (got_val.cnpj < truth.cnpj ? got_val.cnpj : truth.cnpj)
                    + (got_val.cnj < truth.cnj ? got_val.cnj : truth.cnj)
                    + (got_val.phone < truth.phone ? got_val.phone : truth.phone)
                    + (got_val.email < truth.email ? got_val.email : truth.email);
    uint32_t val_total  = got_val.cpf + got_val.cnpj + got_val.cnj + got_val.phone + got_val.email;
    uint32_t fmt_total  = got_fmt.cpf + got_fmt.cnpj + got_fmt.cnj + got_fmt.phone + got_fmt.email;
    uint32_t fmt_fp = (fmt_total > true_total) ? (fmt_total - true_total) : 0u;
    double val_prec = (val_total > 0u) ? (100.0 * (double)tp_val / (double)val_total) : 0.0;
    double val_rec  = (true_total > 0u) ? (100.0 * (double)tp_val / (double)true_total) : 0.0;

    printf("CORPUS: docs=%d | bytes=%zu (%.2f MiB / %.2f MB) | true_PII=%u | decoys=%u\n",
           NDOCS, pos, (double)pos / (1024.0 * 1024.0), (double)pos / 1e6, true_total, decoys_injected);
    printf("VALIDATED_SCANNER : detected=%u/%u (CPF=%u CNPJ=%u CNJ=%u PH=%u EM=%u) | rejected_decoys=%u/%u | Precision=%.2f%% Recall=%.2f%%\n",
           val_total, true_total, got_val.cpf, got_val.cnpj, got_val.cnj, got_val.phone, got_val.email,
           got_val.rejected_decoys, decoys_injected, val_prec, val_rec);
    printf("FORMAT_ONLY_BASE  : detected=%u (FP=%u false positives) | Precision=%.2f%%\n",
           fmt_total, fmt_fp, (fmt_total > 0u) ? (((double)true_total / (double)fmt_total) * 100.0) : 0.0);

    if (val_total != true_total || tp_val != true_total || got_val.rejected_decoys != decoys_injected) {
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
    double mib = (double)pos / (1024.0 * 1024.0);
    double dec_mb = (double)pos / 1e6;
    printf("FORMAT_ONLY_TPUT  : median=%6.2f ms (%6.1f MiB/s | %6.1f MB/s) | rIQR=%4.2f%% [%s]\n",
           mf/1000.0, mib/(mf/1e6), dec_mb/(mf/1e6), rf, rf <= 5.0 ? "PASS" : "NOISY");
    printf("VALIDATED_TPUT    : median=%6.2f ms (%6.1f MiB/s | %6.1f MB/s) | rIQR=%4.2f%% [%s] | overhead=%4.2fx (rIQR=%4.2f%% [%s])\n",
           mv/1000.0, mib/(mv/1e6), dec_mb/(mv/1e6), rv, rv <= 5.0 ? "PASS" : "NOISY", mr, rr, rr <= 5.0 ? "PASS" : "NOISY");
    printf("SINK=%u\n", sink);
    free(corpus);
    return 0;
}
