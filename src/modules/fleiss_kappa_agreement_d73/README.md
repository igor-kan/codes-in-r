# Fleiss Kappa Multi-Rater Categorical Agreement (`fleiss_kappa_agreement_d73`)

> Category: **Categorical Agreement** | Language: **R (Base 4.x)**

## Overview

Computes Fleiss kappa across any number of raters from a subjects-by-categories count matrix, correcting observed pairwise agreement for chance agreement implied by category marginals.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * K + K) rater count normalization and marginal averaging` |
| **Space Complexity** | `O(N * K) count matrix input` |

## Mathematical & Safety Invariants

- Perfect agreement returns kappa equal to one and observed agreement equal to one.
- Permuting subjects or consistently relabeling categories leaves kappa unchanged.
- The observed and expected agreement proportions lie between zero and one.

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
