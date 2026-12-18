# Theil General Entropy T Inequality Index (`theil_index_r_d71`)

> Category: **Inequality Measurement** | Language: **R (Base 4.x)**

## Overview

Computes the Theil T index as the mean over observations of each income share multiplied by the log ratio of that share to the uniform share, with zero incomes contributing zero entropy.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) log-share entropy accumulation over N observations` |
| **Space Complexity** | `O(N) normalized share vector` |

## Mathematical & Safety Invariants

- The index is nonnegative and zero for perfectly equal positive vectors.
- The index is invariant under positive scaling and permutation.
- All-zero vectors report zero index and zero mean.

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
