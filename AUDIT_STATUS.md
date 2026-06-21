# Audit Status

## Current audit-delivery bundle

`CoreLangAI2_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip`

Status:

`AUDIT-DELIVERY-BUNDLE PASS / RUNTIME UNCHANGED`

## What v40.1 fixed

The earlier v40 delivery bundle was in scope and runtime-unchanged, but it contained a packaging defect: three embedded artifact ZIP files did not match their `.zip.sha256` sidecars.

v40.1 fixes that defect by embedding the corrected current copies of:

| Artifact | SHA256 | Size |
|---|---|---:|
| `CoreLangAI2_v34_1_V25_1_ADVERSARIAL_TEST_EXPANSION_HARNESS_FIX.zip` | `0a60d69cccd7e8454eeb8fac0f8c890b4f45c2ba759af31c0fed0f76296407e1` | 17203 |
| `CoreLangAI2_v35_V25_1_FRAME_ROUTE_SEQUENCE_COUNTER_FUZZ_TEST_OVERLAY.zip` | `7d9fc911f2d309f3a2677bd4705b0bc4f343075c0324b7edd7b81e8d34fe23e8` | 24359 |
| `CoreLangAI2_v37_V25_1_HANDSHAKE_KEY_EXCHANGE_FUZZ_TEST_OVERLAY.zip` | `67328f9956ab9225a54438abe791ebba23ef4307376590648310c52ae1f41038` | 29833 |

All 15 embedded ZIP files in `artifacts/` match their corresponding sidecars in v40.1.

## Current state preserved by v40.1

- Runtime endpoint: `v25.1 PASS`
- Branch B overlays: `v34/v34.1/v35/v36/v37 PASS, runtime unchanged`
- v38.1: artifact-index correction PASS / runtime unchanged
- v39: DOC-RATIONALE PASS / runtime unchanged
- v39.2: continuity-correction PASS / runtime unchanged
- v40.1: corrected delivery bundle / runtime unchanged
- Current internal continuity label: `Recovery v50.3`

## External audit status

External audit is **pending**.

This repository and the v40.1 bundle are prepared for review, but they do not claim that an external audit has already been completed.
