# Szekely Distance Covariance and Distance Correlation Test (`distance_correlation_r_d63`)

> Category: **Multivariate Dependence** | Language: **R (Base 4.x)**

## Overview

Measures nonlinear dependence between two numeric variables by double-centering their pairwise distance matrices and forming normalized distance covariance and distance correlation statistics.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) pairwise distance matrices with double centering and Frobenius inner products` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- Distance correlation lies in [0, 1], is symmetric, and equals one under invertible affine maps of either argument.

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
