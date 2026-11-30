# Bradley-Terry Paired-Comparison Strength MLE (`bradley_terry_mle_r_d63`)

> Category: **Ranking Models** | Language: **R (Base 4.x)**

## Overview

Estimates latent Bradley-Terry strengths from pairwise win counts with the Zermelo minorization-maximization iteration, normalizing strengths to a probability simplex and reporting the maximized log-likelihood.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * N^2) minorization-maximization iterations over a win-count matrix` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- Strengths are positive and sum to one, two-player fits match the win ratio, and scaling all counts leaves the estimate unchanged.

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
