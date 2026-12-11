# Conjugate Gradient Symmetric Linear Solver (`conjugate_gradient_solver_r_d69`)

> Category: **Numerical Linear Algebra** | Language: **R (Base 4.x)**

## Overview

Solves a symmetric positive-definite linear system by the conjugate gradient method, iterating residual-conjugate directions until the relative residual falls below tolerance and reporting the solution, iteration count, and final residual norm.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(I * N^2) matrix-vector products over I Krylov iterations` |
| **Space Complexity** | `O(N) vectors and O(N^2) matrix` |

## Mathematical & Safety Invariants

- The residual norm is non-increasing, the solution matches a direct solve on well-conditioned systems, and scaling both the matrix and right-hand side leaves the solution unchanged.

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
