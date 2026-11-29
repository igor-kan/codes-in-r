# Covariance Eigen-Decomposition Principal Component Analysis (`pca_eigen_r_d62`)

> Category: **Multivariate Analysis** | Language: **R (Base 4.x)**

## Overview

Performs principal component analysis by forming the sample covariance with a vectorised crossproduct and diagonalising it with a symmetric eigensolver, returning variances, orthonormal loadings, and component scores.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * D^2 + D^3) crossproduct covariance plus symmetric eigen-decomposition` |
| **Space Complexity** | `O(N * D + D^2)` |

## Mathematical & Safety Invariants

- Eigenvalues sum to the total variance, loadings are orthonormal, and scores are mutually uncorrelated.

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
