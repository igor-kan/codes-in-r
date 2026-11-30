# Bivariate VAR Granger Causality F-Test (`granger_causality_r_d63`)

> Category: **Time Series Causality** | Language: **R (Base 4.x)**

## Overview

Tests whether past values of one series improve the linear prediction of another by comparing restricted autoregressive and unrestricted bivariate VAR residual sums of squares with an F statistic.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(T * P^2) restricted and unrestricted least-squares fits per lag order` |
| **Space Complexity** | `O(T * P)` |

## Mathematical & Safety Invariants

- The F statistic is nonnegative, degrees of freedom are exact, and the test is invariant to nonzero rescaling of the candidate cause.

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
