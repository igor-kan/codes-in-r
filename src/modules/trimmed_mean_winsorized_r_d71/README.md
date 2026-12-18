# Symmetric Trimmed Mean and Winsorized Mean Pair (`trimmed_mean_winsorized_r_d71`)

> Category: **Robust Location** | Language: **R (Base 4.x)**

## Overview

Computes the symmetrically trimmed mean and winsorized mean for a chosen tail proportion, removing or clamping an equal number of extreme order statistics at each end of the sorted sample.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) sorting plus O(N) tail replacement and averaging` |
| **Space Complexity** | `O(N) sorted and winsorized copies` |

## Mathematical & Safety Invariants

- Both location estimates lie between the sample minimum and maximum.
- Both estimates are invariant under permutation of the observations.
- A zero trimming proportion reduces both estimates to the arithmetic mean.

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
