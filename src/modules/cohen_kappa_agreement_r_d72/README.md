# Unweighted Cohen Kappa Inter-Rater Agreement (`cohen_kappa_agreement_r_d72`)

> Category: **Categorical Agreement** | Language: **R (Base 4.x)**

## Overview

Computes unweighted Cohen kappa for two categorical rating vectors by measuring chance-corrected agreement from the observed diagonal proportion and the product of marginal category proportions.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N + K^2) contingency tabulation and marginal expectation` |
| **Space Complexity** | `O(K^2) agreement table` |

## Mathematical & Safety Invariants

- Kappa and the observed agreement proportion both lie in [-1, 1] and [0, 1] respectively.
- Swapping raters or consistently relabeling categories leaves kappa unchanged.
- Perfect agreement on a non-degenerate table returns kappa equal to one.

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
