# Herfindahl-Hirschman Market Concentration Index (`herfindahl_hirschman_index_r_d72`)

> Category: **Concentration Measurement** | Language: **R (Base 4.x)**

## Overview

Computes the Herfindahl-Hirschman concentration index as the sum of squared normalized nonnegative weights and reports the effective number of equally sized components as its reciprocal.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) normalization and squared-share accumulation` |
| **Space Complexity** | `O(N) normalized share vector` |

## Mathematical & Safety Invariants

- The index lies between 1/n and 1 for any vector of n nonnegative weights.
- The index is invariant under permutation and positive rescaling of the weights.
- Equal positive weights yield an index of exactly 1/n.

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
