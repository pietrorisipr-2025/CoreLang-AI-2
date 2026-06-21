# Release Notes — v40.1

## Package

`CoreLangAI2_v40_1_EXTERNAL_AUDIT_DELIVERY_BUNDLE_ARTIFACT_SIDECAR_FIX_DOC_ONLY.zip`

## Verdict

`AUDIT-DELIVERY-BUNDLE PASS / RUNTIME UNCHANGED`

## Summary

v40.1 is the corrected external-audit delivery bundle.

It fixes the v40 packaging defect where three embedded artifact ZIP files were stale and did not match their `.zip.sha256` sidecars.

The corrected embedded artifacts are:

- v34.1 harness fix: `0a60d69cccd7e8454eeb8fac0f8c890b4f45c2ba759af31c0fed0f76296407e1`
- v35 route/sequence/counter fuzz overlay: `7d9fc911f2d309f3a2677bd4705b0bc4f343075c0324b7edd7b81e8d34fe23e8`
- v37 handshake/key-exchange fuzz overlay: `67328f9956ab9225a54438abe791ebba23ef4307376590648310c52ae1f41038`

All embedded ZIP files in the v40.1 `artifacts/` directory match their sidecars.

## Runtime impact

None.

v40.1 introduces:

- no runtime source;
- no `cl6_link.py`;
- no patch-only runtime archive;
- no new tests or runner;
- no runtime execution request;
- no endpoint advance;
- no external-audit-completed claim.

## Known non-blocking documentation notes

- One PowerShell example in `docs/06_REPRODUCIBILITY_AND_HASH_CHECKS.md` may contain control characters in sample path strings.
- One historical v36 sidecar may contain an absolute path in the filename field; the declared hash is correct.

These notes do not affect package integrity, authoritative indexes, embedded ZIP sidecar alignment, or claim boundary.

## Recommended use

Use v40.1 as the clean delivery bundle for an external auditor.

Use Recovery v50.3 only as internal continuity, not as a protocol endpoint or external-audit result.
