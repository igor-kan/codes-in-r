# Mann-Kendall Monotonic Trend Test (`mann_kendall_trend_r_d68`)

> Category: **Nonparametric Trend** | Language: **R (Base 4.x)**

## Overview

Detects a monotonic trend in a time-ordered series by summing pairwise sign differences, applying the tie-corrected null variance, and forming the continuity-corrected normal score and two-sided p-value.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) pairwise sign accumulation with O(N) tie correction` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- A strictly increasing series attains the maximum statistic, reversing the series negates it, and a constant series reports zero variance.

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
