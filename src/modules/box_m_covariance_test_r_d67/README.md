# Box M Homogeneity of Covariance Matrices (`box_m_covariance_test_r_d67`)

> Category: **Multivariate Diagnostics** | Language: **R (Base 4.x)**

## Overview

Tests whether several groups share a common covariance matrix by contrasting the pooled within-group log-determinant with the pooled individual log-determinants of each group covariance, with the standard Box scaling correction.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * N * P^2 + K * P^3) covariance determinants and pooled log-determinant` |
| **Space Complexity** | `O(K * P^2)` |

## Mathematical & Safety Invariants

- The statistic is non-negative and is invariant to adding a constant to every variable or to rescaling every variable by a common positive factor.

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
