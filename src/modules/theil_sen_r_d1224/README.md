# Theil-Sen Robust Pairwise Median Slope Regressor (`theil_sen_r_d1224`)

> Category: **Robust Regression** | Language: **R (Base 4.x)**

## Overview

Estimates linear slope via median of pairwise secant slopes resisting up to ~29.3% gross outlier contamination.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) pairwise slope median estimation` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- Recovers exact true slope and intercept even with an extreme gross outlier.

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
