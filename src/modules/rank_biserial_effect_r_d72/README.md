# Rank-Biserial Correlation Effect Size from Two-Sample Ranks (`rank_biserial_effect_r_d72`)

> Category: **Effect Size Estimation** | Language: **R (Base 4.x)**

## Overview

Computes the rank-biserial correlation from the Wilcoxon-Mann-Whitney rank sum of the first group, rescaling the U statistic onto the [-1, 1] effect-size interval while handling tied observations with average ranks.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O((n1 + n2) log(n1 + n2)) pooled average-rank assignment` |
| **Space Complexity** | `O(n1 + n2) pooled rank vector` |

## Mathematical & Safety Invariants

- The correlation lies in [-1, 1] and equals 2U/(n1*n2) - 1.
- Swapping the two groups negates both U and the rank-biserial correlation.
- Positive affine rescaling of all observations leaves the correlation unchanged.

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
