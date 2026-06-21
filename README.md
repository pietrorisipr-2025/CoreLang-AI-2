# CoreLangAI2

CoreLangAI2 is published here as an audit-delivery documentation/evidence package for review.

The current public bundle is:

`CoreLangAI2_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip`

## Current status

- Current validated runtime endpoint: `v25.1 PASS`
- Latest audit-delivery bundle: `v40.1`
- v40.1 status: `AUDIT-DELIVERY-BUNDLE PASS / RUNTIME UNCHANGED`
- External audit status: pending, not completed
- Current internal continuity label: `Recovery v50.3`
- Previous clean recovery label: `Recovery v50.2`

## What this repository contains

Recommended layout:

```text
bundles/
  CoreLangAI2_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip
  CoreLangAI2_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip.sha256
  MESSAGE_TO_VALIDATOR_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip
  MESSAGE_TO_VALIDATOR_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip.sha256

validator/
  VALIDATOR_RESPONSE_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.md

continuity/
  CoreLangAI2_NEXT_CHAT_v50_3_POST_V40_1_AUDIT_DELIVERY_BUNDLE_PASS_2026-06-21.zip
  CoreLangAI2_NEXT_CHAT_v50_3_POST_V40_1_AUDIT_DELIVERY_BUNDLE_PASS_2026-06-21.zip.sha256
  CoreLangAI2_RECOVERY_v50_3_POST_V40_1_AUDIT_DELIVERY_BUNDLE_PASS_2026-06-21_LITE_DOCS.zip
  CoreLangAI2_RECOVERY_v50_3_POST_V40_1_AUDIT_DELIVERY_BUNDLE_PASS_2026-06-21_LITE_DOCS.zip.sha256
  CoreLangAI_ROADMAP_v7_POST_V40_1_AUDIT_DELIVERY_BUNDLE_PASS_2026-06-21.zip
  CoreLangAI_ROADMAP_v7_POST_V40_1_AUDIT_DELIVERY_BUNDLE_PASS_2026-06-21.zip.sha256
```

The full recovery archive may be provided as a GitHub Release asset if needed, rather than committed to the repository root.

## Important boundary

This repository does **not** claim:

- external audit completion;
- production-security certification;
- a runtime endpoint beyond `v25.1 PASS`;
- a general formal proof;
- unbounded verification;
- Signal Double Ratchet;
- continuous full PCS;
- CLAIDH1 replacement;
- inline ACK implementation;
- fully solved lost-inline-accept liveness;
- vector/embedding channels being forbidden forever.

## How to verify

From the repository root:

```bash
sha256sum -c bundles/CoreLangAI2_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip.sha256
unzip -t bundles/CoreLangAI2_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip
```

After extracting the bundle, verify its internal manifest and embedded artifact sidecars according to the bundle's own documentation.

## Suggested next step

Use `v40.1` as the package to deliver to an external auditor.

Any future runtime work should start from a new design-lock branch before code changes.
