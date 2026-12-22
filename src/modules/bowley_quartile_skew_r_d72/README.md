# Bowley Quartile Skewness Coefficient (`bowley_quartile_skew_r_d72`)

> Category: **Robust Distribution Shape** | Language: **R (Base 4.x)**

## Overview

Computes the Bowley quartile skewness as the difference between the upper and lower quartile spans divided by the interquartile range, yielding a robust bounded shape measure unaffected by extreme tail outliers.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) order-statistic quantile evaluation` |
| **Space Complexity** | `O(N) quantile computation workspace` |

## Mathematical & Safety Invariants

- The coefficient lies in [-1, 1] whenever the interquartile range is positive.
- Shifting or positively rescaling all observations leaves the coefficient unchanged.
- Reflecting the sample across zero negates the coefficient.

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
