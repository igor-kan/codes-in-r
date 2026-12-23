# Iteratively Reweighted Huber M-Estimator for Robust Location (`huber_loc_r_d1223`)

> Category: **Robust Statistics** | Language: **R (Base 4.x)**

## Overview

Estimates central location robustly under heavy-tailed outliers by minimizing the piecewise quadratic/linear Huber loss.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(I * N) IRLS winsorized weight updates` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Resists gross extreme outliers compared to classical arithmetic mean.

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
