# Adaptive Simpson Recursive Quadrature (`adaptive_simpson_quad_r_d67`)

> Category: **Numerical Integration** | Language: **R (Base 4.x)**

## Overview

Integrates a scalar function over a finite interval by recursive Simpson subdivision, estimating the local defect between one and two panel rules and refining only the halves whose Richardson-corrected error estimate exceeds the halved tolerance.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(E) recursive bisection with E function evaluations` |
| **Space Complexity** | `O(log(1/tol)) recursion` |

## Mathematical & Safety Invariants

- The estimate is exact for polynomials of low degree, linear in a constant multiplier, additive across an interior split point, and sign-flipping when the integration limits are reversed.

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
