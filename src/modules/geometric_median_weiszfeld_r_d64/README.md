# Weiszfeld Geometric Median Multivariate Location Solver (`geometric_median_weiszfeld_r_d64`)

> Category: **Robust Location** | Language: **R (Base 4.x)**

## Overview

Computes the multivariate geometric median by Weiszfeld's weighted-mean fixed-point iteration, down-weighting distant observations and detecting coincidence with a data point.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * N * D) weighted-mean iterations until relative displacement vanishes` |
| **Space Complexity** | `O(N * D)` |

## Mathematical & Safety Invariants

- The estimate is translation and scale equivariant and never raises the sum of Euclidean distances relative to the sample mean.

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
