# Balanced Two-Way ANOVA With Interaction (`two_way_anova_interaction_r_d66`)

> Category: **Experimental Design** | Language: **R (Base 4.x)**

## Overview

Partitions the total sum of squares of a balanced two-factor experiment into main effects, interaction, and residual components and reports mean squares, F statistics, and upper-tail p-values.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) cell-sum accumulation over a balanced factorial crossing` |
| **Space Complexity** | `O(A * B)` |

## Mathematical & Safety Invariants

- The four sum-of-squares components add exactly to the total corrected sum of squares and the interaction F statistic vanishes for a purely additive cell-mean structure.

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
