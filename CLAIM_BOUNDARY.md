# Claim Boundary

This repository uses conservative wording.

## Accepted claims

- `Runtime endpoint v25.1 PASS`
- `v40.1 AUDIT-DELIVERY-BUNDLE PASS / RUNTIME UNCHANGED`
- `External audit pending`
- `v28.2 bounded TLC PASS under stated finite configuration`
- `v32.2 bounded TLC PASS under stated finite configuration`
- `Branch B adversarial/fuzz evidence v34-v37 PASS / runtime unchanged`
- `Recovery v50.3 is an internal continuity label`

## Forbidden claims

Do **not** claim:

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

## Wording to use

Use:

```text
CoreLangAI2 is currently provided as a documentation/evidence audit-delivery package.
The latest delivery bundle is v40.1, validated as AUDIT-DELIVERY-BUNDLE PASS / RUNTIME UNCHANGED.
The validated runtime endpoint remains v25.1 PASS.
External audit is pending, not completed.
```

Avoid:

```text
production ready
externally audited
formally proven
unbounded verified
Signal-compatible Double Ratchet
PCS complete
runtime endpoint v40.1
```
