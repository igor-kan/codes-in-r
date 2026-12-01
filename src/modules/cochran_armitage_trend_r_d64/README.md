# Armitage-Cochran Ordered Binomial Trend Test (`cochran_armitage_trend_r_d64`)

> Category: **Categorical Trend Testing** | Language: **R (Base 4.x)**

## Overview

Tests for a monotone trend in binomial proportions across ordered exposure groups by contrasting score-weighted success counts with their common Bernoulli variance under a constant success probability.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) weighted score and Bernoulli variance accumulation across K exposure groups` |
| **Space Complexity** | `O(K)` |

## Mathematical & Safety Invariants

- The chi-square statistic is invariant under positive affine rescaling of the group scores and vanishes exactly when every group has the common success rate.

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
