# One-Sample Wilcoxon Signed-Rank Statistic (`wilcoxon_signed_rank_r_d71`)

> Category: **Nonparametric Tests** | Language: **R (Base 4.x)**

## Overview

Computes the positive and negative signed-rank sums for one-sample differences against a hypothesized center, discarding exact zeros and assigning average ranks to tied absolute magnitudes.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) absolute-difference ranking plus O(N) signed sums` |
| **Space Complexity** | `O(N) rank vector` |

## Mathematical & Safety Invariants

- Positive and negative rank sums add to n(n + 1) / 2 over retained observations.
- Negating all differences swaps the positive and negative rank sums.
- The reported statistic equals the smaller of the two rank sums.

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
