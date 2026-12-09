# Cramer's V Contingency Association Coefficient (`cramers_v_assoc_r_d68`)

> Category: **Categorical Association** | Language: **R (Base 4.x)**

## Overview

Measures the strength of association between two categorical variables from a contingency table by computing Pearson's chi-squared statistic and normalising it by the sample size and the smaller table dimension.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(R * C) expected-count construction plus chi-squared accumulation` |
| **Space Complexity** | `O(R * C)` |

## Mathematical & Safety Invariants

- The coefficient lies in [0, 1], is invariant to transposing the table, and reaches one for a perfectly diagonalised table.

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
