# Pearson Chi-Square Goodness-of-Fit Statistic & p-Value (`chi2_gof_r_d1224`)

> Category: **Hypothesis Testing** | Language: **R (Base 4.x)**

## Overview

Computes Pearson's chi-square statistic, degrees of freedom, and upper-tail p-value against expected counts.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) observed-vs-expected squared deviation sum` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Exact match between observed and expected yields chi2 == 0 and p_val == 1.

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
