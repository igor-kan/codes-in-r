# Chow Structural-Break F Statistic Test (`chow_structural_break_test_r_d66`)

> Category: **Econometric Diagnostics** | Language: **R (Base 4.x)**

## Overview

Tests whether two linear-regression regimes share the same intercept and slope by comparing the pooled residual sum of squares with the sum of the two segment residual sums of squares through an F statistic.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) QR residual sums for the pooled regression and both split segments` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The statistic is non-negative and is invariant to adding a constant to the response or to rescaling the response by a positive factor.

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
