# Lee-Seung Multiplicative Nonnegative Matrix Factorization (`nmf_multiplicative_r_d63`)

> Category: **Matrix Factorization** | Language: **R (Base 4.x)**

## Overview

Approximates a nonnegative data matrix by a product of two nonnegative factors using Lee-Seung multiplicative updates that monotonically reduce the Frobenius reconstruction error.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * M * N * R) multiplicative Frobenius updates per iteration` |
| **Space Complexity** | `O(M * N + R * (M + N))` |

## Mathematical & Safety Invariants

- Factors stay nonnegative, dimensions match the requested rank, and the Frobenius error is non-increasing over iterations.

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
