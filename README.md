# br-pii-nodiv-c17

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25305948.svg)](https://doi.org/10.5281/zenodo.25305948)
[![Standard: ISO C17](https://img.shields.io/badge/Standard-ISO%20C17-00599C.svg)]()
[![ORCID](https://img.shields.io/badge/ORCID-0009--0009--8291--4263-A6CE39.svg)](https://orcid.org/0009-0009-8291-4263)
[![Bitcoin Prior Art](https://img.shields.io/badge/Bitcoin%20Block-%23980431-F7931A.svg)](proof/registrarobra/README.md)

**Reproducible artifact for ZND-24:** *"Deterministic Zero-LLM, Zero-Malloc, Division-Free Brazilian PII Detection Under LGPD in ISO C17"* (R. Morbeck, Merun Labs, Brasília, DF, Brazil).

## Overview

A single-pass, zero-dependency, zero-`malloc`, division-free ISO C17 scanner for structured Brazilian PII under Brazil's LGPD (Law No. 13.709/2018):
1. **5 PII Classes Validated Mathematically:** CPF (`mod 11` + repeated-digit bitmask), CNPJ (`mod 11`), CNJ 20-digit judicial numbers (Barrett `mod 97`), Brazilian mobile phones, and emails.
2. **ISA Gate Purity (`MSVC 19.50 x64 /O2`):** `scan_br_pii_nodiv` compiles to **`382` instructions with `0` FP, `0` DIV, `0` `__chkstk`, and `0` VEX/EVEX**.
3. **100.00% Precision & Recall at `693.1 MB/s`:** tested on `50,000` synthetic Portuguese contracts (`12.35 MB`) containing `250,000` true PII entities and `150,000` adversarial decoys.

## Quick Reproduction

### Linux / macOS (GCC or Clang)
```bash
make test
```

### Windows (MSVC x64 Developer Command Prompt)
```bat
build_msvc.bat
```

## Reference Results (`MSVC 19.50 x64 /O2`, `50,000` Contracts = `12.35 MB`, `r = 15` ABBA)

| Scanner Kernel | Insns | FP/DIV/CHK | True Pos. | False Pos. | Precision | Median (`ms`) | Throughput |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `scan_br_pii_format_only` | `84` | `0 / 0 / 0` | `250,000` | `150,000` | `62.50%` | `10.03` | `1,174.4 MB/s` |
| **`scan_br_pii_nodiv` (Validated)** | **`382`** | **`0 / 0 / 0`** | **`250,000`** | **`0`** | **`100.00%`** | **`16.99`** | **`693.1 MB/s`** (`1.69x`, `rIQR 4.51%`) |

## Companion Papers & Provenance

- **Bilingual Preprints (`CC BY 4.0`):** [`paper/ZND-24_Deterministic_Brazilian_PII_NoDiv_C17_EN.pdf`](paper/ZND-24_Deterministic_Brazilian_PII_NoDiv_C17_EN.pdf) (`EN`) · [`paper/ZND-24_Deteccao_PII_Brasil_NoDiv_C17_PT-BR.pdf`](paper/ZND-24_Deteccao_PII_Brasil_NoDiv_C17_PT-BR.pdf) (`PT-BR`).
- **Prior-Art Anchoring (Bitcoin Block `#980431`):** Independent Bitcoin mainnet timestamping via RegistrarObra in [`proof/registrarobra/`](proof/registrarobra/README.md) (`TX 649e5a3540511b4a08b392751b2f48c07128f000c3e2c7defbe2efbcd43c861f` — 8-language certificates + `.ots` OpenTimestamps proofs).

## Methodology Note

*AI-Accelerated Research:* Conception, architecture, experimental hypotheses, engineering decisions, and full accountability belong to the human author (R. Morbeck, Merun Labs). AI coding and editorial assistants were used to accelerate drafting, typesetting, and bilingual editing; all benchmarks, disassembly audits, and formal proofs were executed deterministically on real hardware and are independently reproducible with the build/test scripts above.

## License

Code is released under the **MIT License** (`LICENSE`). Accompanying bilingual preprints (`EN` and `PT-BR`) in `paper/` and on Zenodo are licensed under **CC BY 4.0**.

## v1.2.0 Dual-Silicon Update (ACM/IEEE/USENIX Standard)
- **Dual-Silicon v1.1 Replication (Linux Intel Arrow Lake / GCC 15.2.0):** **`1,715.6 MB/s`** (`1.72 GB/s`, `6.87 ms`, `rIQR 2.11%`) single-core validated throughput with `100.00%` precision/recall (`250k/250k` TP, `150k/150k` decoys rejected) and `0 FP/DIV/CHK/EVEX` certified by ISA Gate.
