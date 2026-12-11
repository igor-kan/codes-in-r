# Pettitt Nonparametric Change-Point Test (`pettitt_change_point_r_d69`)

> Category: **Change-Point Detection** | Language: **R (Base 4.x)**

## Overview

Locates a single distributional change point in a time-ordered series by maximising the absolute Pettitt sign statistic over every prefix split, then converting the maximum into an approximate exponential-tail p-value.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) sign accumulation over all prefix split points` |
| **Space Complexity** | `O(1) running split statistic` |

## Mathematical & Safety Invariants

- The statistic is invariant to adding a constant, reversing the series preserves its magnitude, and the change point always lies strictly inside the sample.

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
