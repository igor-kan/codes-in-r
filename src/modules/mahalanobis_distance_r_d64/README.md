# Mahalanobis Distance Matrix-Covariance Solver (`mahalanobis_distance_r_d64`)

> Category: **Multivariate Distance** | Language: **R (Base 4.x)**

## Overview

Computes per-row Mahalanobis distances from a centre using the inverse sample covariance, regularising ill-conditioned covariance matrices before the linear solve.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * D^2 + D^3) centered quadratic forms with one covariance solve` |
| **Space Complexity** | `O(N * D + D^2)` |

## Mathematical & Safety Invariants

- Distances are non-negative, zero at the centre, and invariant under invertible affine changes of coordinates.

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
