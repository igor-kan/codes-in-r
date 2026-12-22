# Geometric and Harmonic Mean Location Pair (`geometric_harmonic_mean_r_d72`)

> Category: **Descriptive Statistics** | Language: **R (Base 4.x)**

## Overview

Computes the geometric mean through the mean of logarithms and the harmonic mean through reciprocal summation for strictly positive finite observations, reporting the arithmetic mean alongside for comparison.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) log-domain product accumulation and reciprocal summation` |
| **Space Complexity** | `O(N) input copy` |

## Mathematical & Safety Invariants

- The harmonic mean never exceeds the geometric mean, which never exceeds the arithmetic mean.
- All three means rescale linearly under positive scalar multiplication.
- Constant positive vectors return that constant for every mean.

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
