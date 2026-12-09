# Kendall Tau-b Rank Correlation with Tie Correction (`kendall_tau_b_corr_r_d68`)

> Category: **Rank Correlation** | Language: **R (Base 4.x)**

## Overview

Computes Kendall's tau-b rank correlation from the pairwise sign agreement of two paired samples, correcting the denominator for ties in either variable and reporting an asymptotic normal test of independence.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) pairwise concordance / discordance sign accumulation` |
| **Space Complexity** | `O(1) running counters` |

## Mathematical & Safety Invariants

- The coefficient lies in [-1, 1], is symmetric in its arguments, and equals one for any strictly increasing concordant sample.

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
