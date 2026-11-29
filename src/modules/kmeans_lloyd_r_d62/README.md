# Lloyd Iterative K-Means Partition with Monotone Inertia (`kmeans_lloyd_r_d62`)

> Category: **Cluster Analysis** | Language: **R (Base 4.x)**

## Overview

Partitions observations into k Euclidean clusters by alternating nearest-centroid assignment with arithmetic-mean updates until the centroid displacement drops below tolerance, recording decreasing within-cluster inertia.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * K * D) assignment and centroid refresh per iteration` |
| **Space Complexity** | `O(N * D + K * D)` |

## Mathematical & Safety Invariants

- Within-cluster inertia is non-increasing across iterations and labels partition every point.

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
