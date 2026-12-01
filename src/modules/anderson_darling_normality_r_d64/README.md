# Anderson-Darling Normality Goodness-of-Fit Statistic (`anderson_darling_normality_r_d64`)

> Category: **Goodness of Fit** | Language: **R (Base 4.x)**

## Overview

Computes the Anderson-Darling A-squared statistic for normality after standardising the sample with its own mean and standard deviation, together with the small-sample adjusted statistic.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) sorting plus O(N) cumulative probability accumulation` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The statistic is invariant under positive affine rescaling and a single extreme outlier increases it sharply.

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
