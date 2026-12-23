# Brier Score Reliability and Resolution Decomposition (`brier_score_decomp_d73`)

> Category: **Forecast Verification** | Language: **R (Base 4.x)**

## Overview

Decomposes the mean squared probability forecast error into reliability, resolution, and uncertainty components by grouping forecasts with identical predicted probabilities.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) probability sorting and grouped score accumulation` |
| **Space Complexity** | `O(N) grouped probability and outcome vectors` |

## Mathematical & Safety Invariants

- The Brier score equals reliability minus resolution plus uncertainty.
- Reliability and resolution are nonnegative and the Brier score lies in [0, 1].
- Permuting observations leaves every returned component unchanged.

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
