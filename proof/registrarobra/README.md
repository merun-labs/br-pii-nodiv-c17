# Bitcoin Blockchain Provenance (RegistrarObra)

This directory contains independent prior-art proofs anchored in the **Bitcoin mainnet** via [RegistrarObra](https://registrarobra.com.br) (OpenTimestamps / Merkle root anchoring) for **`br-pii-nodiv-c17` (`ZND-24`)**.

## Bitcoin Mainnet Anchor Summary

| Field | Value |
| :--- | :--- |
| **Bitcoin Block** | `#980431` |
| **Block Timestamp** | `2026-12-16 16:11:14 UTC` (`16/12/2026 13:11:14 BRT`) |
| **Block Hash** | `0000000000000000000064c7885363f3b21fab4d062dfe08822c59845a798615` |
| **Bitcoin Transaction (TXID)** | [`649e5a3540511b4a08b392751b2f48c07128f000c3e2c7defbe2efbcd43c861f`](https://mempool.space/tx/649e5a3540511b4a08b392751b2f48c07128f000c3e2c7defbe2efbcd43c861f) |
| **Declared Author / Holder** | `R. Morbeck` (`Merun Labs Ltda · CNPJ 42.879.955/0001-00`) |

## Anchored Artifacts (`v1.0.0` Prior Art)

| Artifact | SHA-256 | Certificates | OpenTimestamps Proof |
| :--- | :--- | :--- | :--- |
| `ZND-24_Deterministic_Brazilian_PII_NoDiv_C17_EN.pdf` *(v1.0 EN)* | `f9fd91340ecaa29828adf3fe22d6fbb52bea2f19d79d27125d4e1e2283a4f875` | [`paper-en/`](paper-en/) (8 languages: `pt-BR`, `en`, `es`, `fr`, `it`, `de`, `zh-CN`, `ja`) | [`ots/prova-blockchain-arquivo-F59D861C.ots`](ots/prova-blockchain-arquivo-F59D861C.ots) |
| `ZND-24_Deteccao_PII_Brasil_NoDiv_C17_PT-BR.pdf` *(v1.0 PT-BR)* | `3a593e7a6f0ba67c3347c033fd8426fa0c9cf60dc46ae98ccaf75fd54b5172df` | [`paper-pt-br/`](paper-pt-br/) (8 languages: `pt-BR`, `en`, `es`, `fr`, `it`, `de`, `zh-CN`, `ja`) | [`ots/prova-blockchain-arquivo-A3DF2B61.ots`](ots/prova-blockchain-arquivo-A3DF2B61.ots) |
| `ZND-24_br-pii-nodiv-c17_v1.0.0.zip` *(v1.0.0 source archive)* | `9fd2ea4996c0d0b565fb27aa6aa840457392dec0de957ea3df113f028b53e729` | [`source-v1.0.0/`](source-v1.0.0/) (`en`) | [`ots/prova-blockchain-arquivo-6779E3D1.ots`](ots/prova-blockchain-arquivo-6779E3D1.ots) |

## Independent Verification (Zero Third-Party Trust Required)

### 1. Verify Online
- **Bitcoin Explorer (TX):** https://mempool.space/tx/649e5a3540511b4a08b392751b2f48c07128f000c3e2c7defbe2efbcd43c861f
- **Bitcoin Explorer (Block):** https://mempool.space/block/0000000000000000000064c7885363f3b21fab4d062dfe08822c59845a798615
- **RegistrarObra Public Portal:**
  - Paper EN: https://registrarobra.com.br/verificar?hash=f9fd91340ecaa29828adf3fe22d6fbb52bea2f19d79d27125d4e1e2283a4f875
  - Paper PT-BR: https://registrarobra.com.br/verificar?hash=3a593e7a6f0ba67c3347c033fd8426fa0c9cf60dc46ae98ccaf75fd54b5172df
  - Source `v1.0.0`: https://registrarobra.com.br/verificar?hash=9fd2ea4996c0d0b565fb27aa6aa840457392dec0de957ea3df113f028b53e729

### 2. Verify Independently via OpenTimestamps (`ots`)
```bash
# Requires opentimestamps-client (`pip install opentimestamps-client`)
ots verify proof/registrarobra/ots/prova-blockchain-arquivo-F59D861C.ots -f /tmp/v10_anchored.pdf  # extract v1.0 via: git show e97e312:paper/ZND-24_Deterministic_Brazilian_PII_NoDiv_C17_EN.pdf
ots verify proof/registrarobra/ots/prova-blockchain-arquivo-A3DF2B61.ots -f /tmp/v10_anchored.pdf  # extract v1.0 via: git show e97e312:paper/ZND-24_Deteccao_PII_Brasil_NoDiv_C17_PT-BR.pdf
```

> **Version Provenance Note (`v1.0` Anchor vs. `v1.2` PDFs):** The SHA-256 digests and OpenTimestamps (`.ots`) proofs in this directory anchor the **initial `v1.0` release** prior to subsequent `v1.1`/`v1.2` academic revisions. To verify the `.ots` proofs against the exact anchored `v1.0` bytes, extract the `v1.0` file via `git show e97e312:paper/<file>.pdf > /tmp/v10.pdf` (when present in repository history) or use the original `v1.0` Zenodo archival zip rather than passing the revised `v1.2` PDF in `paper/`.
