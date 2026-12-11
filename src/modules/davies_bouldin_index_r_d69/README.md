# Davies-Bouldin Clustering Validity Index (`davies_bouldin_index_r_d69`)

> Category: **Cluster Validity** | Language: **R (Base 4.x)**

## Overview

Scores a hard partition by averaging, over every cluster, the worst ratio of summed within-cluster scatter to the distance between the two cluster centres, producing a lower-is-better separation measure.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K^2 * N * P) within-cluster scatters plus centroid pairwise ratios` |
| **Space Complexity** | `O(K * P) centres and scatters` |

## Mathematical & Safety Invariants

- The index is non-negative, invariant to relabelling clusters, and unchanged by translating or uniformly scaling the data matrix.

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
