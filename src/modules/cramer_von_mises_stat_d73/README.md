# Cramer-von Mises One-Sample Normality Test Statistic (`cramer_von_mises_stat_d73`)

> Category: **Goodness of Fit** | Language: **R (Base 4.x)**

## Overview

Computes the one-sample Cramer-von Mises statistic for testing whether observations follow a standard normal distribution by integrating squared empirical CDF deviations over probability space.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) sorted empirical distribution and quadratic distance accumulation` |
| **Space Complexity** | `O(N) transformed probability vector` |

## Mathematical & Safety Invariants

- The statistic is nonnegative and invariant under permuting the observations.
- Reflecting every observation across zero leaves the statistic unchanged.
- The statistic equals the closed-form expression from ordered normal transforms.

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
