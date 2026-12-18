# Sorted-Weight Gini Inequality Coefficient (`gini_coefficient_r_d71`)

> Category: **Inequality Measurement** | Language: **R (Base 4.x)**

## Overview

Computes the Gini coefficient of a nonnegative vector from sorted order statistics, expressed as the mean absolute pairwise difference normalized by twice the mean, and reports the sample size and total alongside it.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) sorting plus O(N) weighted coefficient accumulation` |
| **Space Complexity** | `O(N) sorted copy` |

## Mathematical & Safety Invariants

- The coefficient lies between zero and (n - 1) / n.
- The coefficient is invariant under positive rescaling and permutation.
- A constant positive vector has a coefficient of zero.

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
