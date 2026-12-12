# Jaccard and Dice Set Similarity (`jaccard_similarity_r_d70`)

> Category: **Set Similarity** | Language: **R (Base 4.x)**

## Overview

Reduces two numeric multisets to their distinct members and reports the Jaccard and Dice similarity coefficients from the shared and combined member counts, with both measures fixed at one for two empty sets.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N + M) unique reduction and intersection counting` |
| **Space Complexity** | `O(N + M) unique member buffers` |

## Mathematical & Safety Invariants

- Both coefficients lie in the closed unit interval.
- The Jaccard coefficient never exceeds the Dice coefficient.
- The coefficients are symmetric in their two arguments.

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
