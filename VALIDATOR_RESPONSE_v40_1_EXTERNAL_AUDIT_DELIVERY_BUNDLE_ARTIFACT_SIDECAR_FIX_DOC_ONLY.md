# Validator Response - v40.1 External Audit Delivery Bundle Artifact Sidecar Fix Doc Only

## Verdict

`v40.1 EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY - AUDIT-DELIVERY-BUNDLE PASS / RUNTIME UNCHANGED`

The v40.1 package validates as the corrected external-audit delivery bundle. The three embedded ZIP/sidecar mismatches found in v40 are fixed, and every embedded artifact ZIP in `artifacts/` now matches its corresponding `.zip.sha256` sidecar.

## Package Integrity

- Core package: `CoreLangAI2_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip`
- Core package SHA256: `1907213F4073E938620F986DBA42566304B7BE8FAD7F70EA2916997D26DA0895`
- Validator-message package: `MESSAGE_TO_VALIDATOR_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip`
- Validator-message package SHA256: `8A862038BA1FB5286BE03F8768566B7A216E826C92EC9A65F9605FD5C1A56FBD`

Both published `.zip.sha256` sidecars matched the observed archive hashes.

Both embedded manifests verified successfully:

- `CoreLangAI2_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY\manifests\MANIFEST.sha256`
- `MESSAGE_TO_VALIDATOR_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY\MANIFEST.sha256`

## Scope Checks

File inventory:

- `.md`: 25 files
- `.json`: 7 files
- `.sha256`: 16 files
- `.zip`: 15 files

Confirmed for v40.1 itself:

- no runtime source introduced;
- no direct `cl6_link.py` introduced;
- no patch-only runtime archive introduced;
- no new v40.1 tests or runner introduced;
- no runtime execution requested or performed;
- no endpoint advance;
- no external-audit-completed claim;
- full `Recovery v50.2` archive is referenced by SHA256 and not embedded.

Historical evidence artifacts remain historical evidence and are not new v40.1 runtime/test work.

## Sidecar Fix Verification

The three v40 packaging defects are fixed:

| Embedded file | Verified SHA256 | Size | Sidecar status |
|---|---|---:|---|
| `CoreLangAI2_v34_1_V25_1_ADVERSARIAL_TEST_EXPANSION_HARNESS_FIX.zip` | `0a60d69cccd7e8454eeb8fac0f8c890b4f45c2ba759af31c0fed0f76296407e1` | 17203 | PASS |
| `CoreLangAI2_v35_V25_1_FRAME_ROUTE_SEQUENCE_COUNTER_FUZZ_TEST_OVERLAY.zip` | `7d9fc911f2d309f3a2677bd4705b0bc4f343075c0324b7edd7b81e8d34fe23e8` | 24359 | PASS |
| `CoreLangAI2_v37_V25_1_HANDSHAKE_KEY_EXCHANGE_FUZZ_TEST_OVERLAY.zip` | `67328f9956ab9225a54438abe791ebba23ef4307376590648310c52ae1f41038` | 29833 | PASS |

All 15 embedded ZIP files in `artifacts/` were checked against their sidecars and passed.

`artifacts/EMBEDDED_ZIP_SIDECAR_ALIGNMENT_v40_1.json` records PASS for every embedded ZIP.

## Index Verification

The authoritative v40.1 indexes match the extracted package:

- `artifacts/ARTIFACT_DELIVERY_INDEX_v40_1.json`: all listed artifact files matched hash and size.
- `artifacts/ARTIFACT_INDEX_v40_1.json`: all listed package files matched hash and size.

The legacy `ARTIFACT_DELIVERY_INDEX_v40.json` and `ARTIFACT_INDEX_v40.json` are preserved as v40 historical artifacts and are not the authoritative v40.1 indexes.

## Evidence Checks

Embedded validator-response evidence matched the local validator responses byte-for-byte for:

- `VALIDATOR_RESPONSE_v34_V25_1_ADVERSARIAL_TEST_EXPANSION_ONLY.md`
- `VALIDATOR_RESPONSE_v34_1_V25_1_ADVERSARIAL_TEST_EXPANSION_HARNESS_FIX.md`
- `VALIDATOR_RESPONSE_v35_V25_1_FRAME_ROUTE_SEQUENCE_COUNTER_FUZZ_TEST_OVERLAY.md`
- `VALIDATOR_RESPONSE_v36_V25_1_AEAD_AAD_AUTH_TAG_FUZZ_TEST_OVERLAY.md`
- `VALIDATOR_RESPONSE_v37_V25_1_HANDSHAKE_KEY_EXCHANGE_FUZZ_TEST_OVERLAY.md`
- `VALIDATOR_RESPONSE_v38_1_BRANCH_B_ARTIFACT_INDEX_CORRECTION_DOC_ONLY.md`
- `VALIDATOR_RESPONSE_v39_STRUCTURED_BINARY_AUDITABILITY_RATIONALE_DOC_ONLY.md`
- `VALIDATOR_RESPONSE_v39_2_VALIDATOR_CAPTURE_AND_CONTINUITY_CORRECTION_DOC_ONLY.md`
- `VALIDATOR_RESPONSE_v40_EXTERNAL_AUDIT_DELIVERY_BUNDLE_DOC_ONLY.md`

## Current State and Claim Boundary

Accepted state preserved by v40.1:

- runtime endpoint: `v25.1 PASS`;
- Branch B overlays: v34/v34.1/v35/v36/v37 PASS, runtime unchanged;
- v38.1: artifact-index correction PASS / runtime unchanged;
- v39: DOC-RATIONALE PASS / runtime unchanged;
- v39.2: continuity-correction PASS / runtime unchanged;
- v40: scope pass / runtime unchanged, with embedded-artifact sidecar correction required;
- v40.1: corrected delivery bundle / runtime unchanged;
- current clean internal recovery label: `Recovery v50.2`;
- `Recovery v50.1`: historical only;
- v39.1: structurally OK but continuity-outdated and not authoritative.

No claim is accepted for:

- runtime endpoint beyond `v25.1 PASS`;
- production-security proof or certification;
- external audit completion;
- general formal proof;
- unbounded verification;
- Signal Double Ratchet;
- continuous full PCS;
- CLAIDH1 replacement;
- inline ACK implementation;
- fully solved lost-inline-accept liveness;
- vector/embedding channels being forbidden forever.

## Non-Blocking Documentation Note

`docs/06_REPRODUCIBILITY_AND_HASH_CHECKS.md` contains control characters in the Windows PowerShell example path strings around the sample extraction directory. This does not affect the package hashes, manifests, authoritative indexes, embedded ZIP sidecar checks, or claim boundary. The actual validator-side checks above were performed directly and passed.

The package is therefore accepted as:

`AUDIT-DELIVERY-BUNDLE PASS / RUNTIME UNCHANGED`
