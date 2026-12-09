# Power Iteration Dominant Eigenpair Solver (`power_iteration_eigen_r_d68`)

> Category: **Numerical Linear Algebra** | Language: **R (Base 4.x)**

## Overview

Extracts the dominant eigenpair of a square matrix by repeatedly multiplying a normalised vector by the matrix and tracking the Rayleigh quotient until the residual norm drops below tolerance or the iteration budget is exhausted.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(I * N^2) matrix-vector products over I iterations` |
| **Space Complexity** | `O(N^2) matrix plus O(N) vector` |

## Mathematical & Safety Invariants

- The returned vector is unit length, the Rayleigh quotient never exceeds the spectral radius in magnitude, and scaling the matrix scales the reported eigenvalue.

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
