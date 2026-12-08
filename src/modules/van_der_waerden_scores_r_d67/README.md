# Van der Waerden Normal-Scores Rank Test (`van_der_waerden_scores_r_d67`)

> Category: **Nonparametric Tests** | Language: **R (Base 4.x)**

## Overview

Ranks the pooled sample, replaces each rank by the corresponding standard-normal quantile, and compares the standardised between-group dispersion of those scores to detect location shifts across two or more treatment groups.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) ranking with O(N) normal-score accumulation` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The statistic is non-negative, its degrees of freedom equal the group count minus one, and it is unchanged by any strictly monotone transformation of the sample.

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
