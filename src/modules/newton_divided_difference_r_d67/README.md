# Newton Divided-Difference Polynomial Interpolation (`newton_divided_difference_r_d67`)

> Category: **Numerical Approximation** | Language: **R (Base 4.x)**

## Overview

Builds the Newton divided-difference coefficients of the unique interpolating polynomial through sorted distinct abscissae and evaluates it in nested Newton form at arbitrary query points.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) divided-difference table with O(N) Horner evaluation per point` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The interpolant reproduces every supplied ordinate exactly, shifting the data by a constant shifts only the leading coefficient, and scaling the ordinates scales every coefficient.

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
