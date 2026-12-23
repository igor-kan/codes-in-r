# RiskMetrics Exponentially Weighted Moving Volatility Tracker (`ewma_vol_r_d1223`)

> Category: **Time-Series Finance** | Language: **R (Base 4.x)**

## Overview

Tracks time-varying return variance sigma_t^2 = lam * sigma_{t-1}^2 + (1 - lam) * r_{t-1}^2 with configurable decay factor.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(T) recursive decay variance filter` |
| **Space Complexity** | `O(T)` |

## Mathematical & Safety Invariants

- EWMA variances remain strictly non-negative across zero and volatile returns.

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
