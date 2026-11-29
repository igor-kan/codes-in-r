# Theil-Sen Median-of-Pairwise-Slopes Robust Regression (`theil_sen_slope_r_d62`)

> Category: **Robust Regression** | Language: **R (Base 4.x)**

## Overview

Estimates a robust simple linear trend as the median of all pairwise slopes, then takes the median residual offset as intercept so a bounded fraction of outliers cannot tilt the fit.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) pairwise slope enumeration with a robust median reduction` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- Perfect lines are recovered exactly and affine rescaling of either axis transforms the slope as c/a.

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
