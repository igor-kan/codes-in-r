# Gauss-Seidel and SOR Iterative Linear Solver (`gauss_seidel_sor_r_d67`)

> Category: **Numerical Linear Algebra** | Language: **R (Base 4.x)**

## Overview

Solves a dense linear system by sweeping rows in place with successive over-relaxation, updating each component from the freshly computed neighbours and iterating until the maximum change falls below the tolerance or the iteration budget is exhausted.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(I * N^2) in-place sweep with O(N) residual evaluation` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- The reported residual is the infinity norm of the true matrix-vector residual and the method converges for strictly diagonally dominant systems and for the tested relaxation range.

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
