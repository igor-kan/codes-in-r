# Kendall Coefficient of Concordance with Tie Correction (`kendall_w_concordance_r_d64`)

> Category: **Rank Agreement** | Language: **R (Base 4.x)**

## Overview

Measures agreement among multiple judges by ranking each column independently, accumulating item rank sums, and applying the standard tie-corrected Kendall W normalisation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(M * N log N) ranking plus O(N * M) tie-group accounting` |
| **Space Complexity** | `O(N * M)` |

## Mathematical & Safety Invariants

- The coefficient lies in the unit interval, equals one for identical judges, and is zero for exactly opposed two-judge rankings.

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
