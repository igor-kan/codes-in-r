# Hodges-Lehmann One-Sample Walsh-Average Location Estimator (`hodges_lehmann_location_d73`)

> Category: **Robust Location** | Language: **R (Base 4.x)**

## Overview

Computes the Hodges-Lehmann location estimator as the median of all pairwise Walsh averages (x_i + x_j)/2 with i <= j, delivering a high-breakdown shift estimate.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2 log N) Walsh average generation and median selection` |
| **Space Complexity** | `O(N^2) Walsh average vector` |

## Mathematical & Safety Invariants

- Shifting every observation by a constant shifts the estimate by the same constant.
- Positive scaling multiplies the estimate by the scale and reflection negates it.
- The estimate depends only on the multiset of observations.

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
