# Adjusted Rand Index Partition Agreement (`adjusted_rand_index_r_d70`)

> Category: **Cluster Agreement** | Language: **R (Base 4.x)**

## Overview

Scores the agreement between two label partitions with the adjusted Rand index, correcting the pair-counting agreement for chance using the contingency table and reporting the raw Rand index alongside it.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) contingency tabulation plus O(K^2) combinatorial correction` |
| **Space Complexity** | `O(K^2) contingency table` |

## Mathematical & Safety Invariants

- Identical partitions score exactly one.
- The adjusted index never exceeds one.
- Swapping the two partitions leaves the adjusted index unchanged.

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
