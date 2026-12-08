# Sylvester Matrix Polynomial Resultant (`polynomial_resultant_sylvester_r_d66`)

> Category: **Computational Algebra** | Language: **R (Base 4.x)**

## Overview

Computes the resultant of two polynomials from the determinant of their Sylvester matrix, yielding zero exactly when the polynomials share a common root and satisfying sign and product identities under argument swaps and factors.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O((M + N)^3) determinant evaluation of the Sylvester matrix` |
| **Space Complexity** | `O((M + N)^2)` |

## Mathematical & Safety Invariants

- Swapping the arguments changes the sign by minus one raised to the product of the degrees, and the resultant with a constant equals that constant raised to the other polynomial degree.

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
