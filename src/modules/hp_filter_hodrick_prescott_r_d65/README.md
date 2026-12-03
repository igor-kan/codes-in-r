# Hodrick-Prescott Trend Filter Pentadiagonal Solver (`hp_filter_hodrick_prescott_r_d65`)

> Category: **Macroeconomic Smoothing** | Language: **R (Base 4.x)**

## Overview

Separates a univariate series into a smooth trend and a stationary cycle by minimising the squared fit error plus a curvature penalty controlled by lambda.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) banded second-difference system assembly plus one dense O(N^3) base-R solve` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- The cycle sums to zero exactly, a straight line is reproduced with zero penalty, and larger lambda yields a monotonically smoother trend.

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
