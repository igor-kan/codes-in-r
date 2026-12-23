# Yule Q Binary Association Coefficient for 2x2 Tables (`yule_q_association_d73`)

> Category: **Categorical Association** | Language: **R (Base 4.x)**

## Overview

Computes Yule's Q association coefficient (ad - bc)/(ad + bc) from a two-by-two contingency table, reporting the cross products and total count alongside the bounded index.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(1) cross-product evaluation of a two-by-two contingency table` |
| **Space Complexity** | `O(1) four cell scalar storage` |

## Mathematical & Safety Invariants

- Yule Q lies in [-1, 1] and equals zero exactly when the cross products match.
- Swapping rows or swapping columns negates Q, while swapping both preserves it.
- Multiplying every cell count by a positive constant leaves Q unchanged.

## Module Architecture

| File | Lifecycle Role |
| :--- | :--- |
| `types.R` | Stage 01 |
| `errors.R` | Stage 02 |
| `interface.R` | Stage 03 |
| `core.R` | Stage 04 |
| `validation.R` | Stage 05 |
| `fast_path.R` | Stage 06 |
| `concurrency.R` | Stage 07 |
| `invariants.R` | Stage 08 |
| `unit_tests.R` | Stage 09 |
| `property_tests.R` | Stage 10 |
| `benchmark.R` | Stage 11 |
| `README.md` | Stage 12 |

## Verification & Execution Example

```text
Rscript unit_tests.R && Rscript property_tests.R && Rscript benchmark.R
```

---
© 2026 Igor Kan
