# br-pii-nodiv-c17

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25305948.svg)](https://doi.org/10.5281/zenodo.25305948)
[![Standard: ISO C17](https://img.shields.io/badge/Standard-ISO%20C17-00599C.svg)]()
[![ORCID](https://img.shields.io/badge/ORCID-0009--0009--8291--4263-A6CE39.svg)](https://orcid.org/0009-0009-8291-4263)
[![Bitcoin Prior Art](https://img.shields.io/badge/Bitcoin%20Block-%23980431-F7931A.svg)](proof/registrarobra/README.md)

**Reproducible artifact for ZND-24:** *"Deterministic Zero-LLM, Zero-Malloc, Division-Free Brazilian PII Detection Under LGPD in ISO C17"* (R. Morbeck, Merun Labs, Brasília, DF, Brazil).

## Overview

A single-pass, zero-dependency, zero-`malloc`, division-free ISO C17 scanner for structured Brazilian PII under Brazil's LGPD (Law No. 13.709/2018):
1. **5 PII Classes Validated Mathematically:** CPF (`mod 11` + repeated-digit bitmask), numeric and Alphanumeric CNPJ (IN RFB No. 2.229/2024, `ASCII - 48` `mod 11`), CNJ 20-digit judicial numbers (Barrett `mod 97`), Brazilian mobile phones (exact 67-DDD Anatel lookup table + word boundaries), and emails.
2. **ISA Gate Purity (`MSVC 19.50 x64 /O2` & `GCC 15.2.0 -O2`):** `scan_br_pii_nodiv` compiles with **`0` FP arithmetic, `0` DIV, `0` `__chkstk`, and `0` VEX/EVEX**.
3. **Synthetic Corpus Precision & Throughput:** tested on `50,000` deterministic synthetic Portuguese contracts (`11.78 MiB = 12.35 MB`, `250,000` valid structured PII + `150,000` decoys), achieving `100.00%` synthetic precision/recall at **`693.1 MiB/s`** (`~727 MB/s`, Windows Zen 2 MSVC) and **`1,715.6 MiB/s`** (`~1,799 MB/s`, Linux Arrow Lake GCC).

## Quick Reproduction

### Linux / macOS (GCC or Clang)
```bash
make test
```

### Windows (MSVC x64 Developer Command Prompt)
```bat
build_msvc.bat
```

## Reference Results (`MSVC 19.50 x64 /O2`, `50,000` Contracts = `11.78 MiB`, `r = 15` ABBA)

| Scanner Kernel | Insns | FP/DIV/CHK | True Pos. | False Pos. | Precision | Median (`ms`) | Throughput |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `scan_br_pii_format_only` | `84` | `0 / 0 / 0` | `250,000` | `150,000` | `62.50%` | `10.03` | `1,174.4 MiB/s` (`1,231 MB/s`) |
| **`scan_br_pii_nodiv` (Validated)** | **`382`** | **`0 / 0 / 0`** | **`250,000`** | **`0`** | **`100.00%`** | **`16.99`** | **`693.1 MiB/s`** (`727 MB/s`, `1.69x`, `rIQR 4.51%`) |

## Companion Papers & Provenance

- **Bilingual Preprints (`CC BY 4.0`):** [`paper/ZND-24_Deterministic_Brazilian_PII_NoDiv_C17_EN.pdf`](paper/ZND-24_Deterministic_Brazilian_PII_NoDiv_C17_EN.pdf) (`EN`) · [`paper/ZND-24_Deteccao_PII_Brasil_NoDiv_C17_PT-BR.pdf`](paper/ZND-24_Deteccao_PII_Brasil_NoDiv_C17_PT-BR.pdf) (`PT-BR`).
- **Prior-Art Anchoring (Bitcoin Block `#980431`):** Independent Bitcoin mainnet timestamping via RegistrarObra in [`proof/registrarobra/`](proof/registrarobra/README.md) (`TX 649e5a3540511b4a08b392751b2f48c07128f000c3e2c7defbe2efbcd43c861f` — 8-language certificates + `.ots` OpenTimestamps proofs).

## Methodology Note

*AI-Accelerated Research:* Conception, architecture, experimental hypotheses, engineering decisions, and full accountability belong to the human author (R. Morbeck, Merun Labs). AI coding and editorial assistants were used to accelerate drafting, typesetting, and bilingual editing; all benchmarks, disassembly audits, and formal proofs were executed deterministically on real hardware and are independently reproducible with the build/test scripts above.

## License

Code is released under the **MIT License** (`LICENSE`). Accompanying bilingual preprints (`EN` and `PT-BR`) in `paper/` and on Zenodo are licensed under **CC BY 4.0**.

## v1.2.0 Update
- **Bare-Metal Linux v1.2 (`Intel Arrow Lake / GCC 15.2.0`, [`results/linux_arrow_lake_v12.txt`](results/linux_arrow_lake_v12.txt)):** Full v1.2 scanner (with word-boundary guards, exact 67-DDD Anatel table, and IN RFB No. 2.229/2024 Alphanumeric CNPJ `12.ABC.345/01DE-35` — `EDGE_CASE_UNIT_TEST: PASS`) compiles to **`680 insns` (`2,889 B`, `0 FP/FMA/DIV/CHK/EVEX` via `ISA Gate v1.2`)** and runs at **`1,085.7 MiB/s` (`1,138.4 MB/s`, `10.85 ms`, `rIQR 1.31% [PASS]`, overhead `2.85x` at `rIQR 1.13%`)** with `250k/250k` TP and `150k/150k` decoys rejected (`v1.1` numeric-only baseline: `1,715.6 MiB/s` / `596 insns`).
