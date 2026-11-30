# Classical Multidimensional Scaling from Double-Centered Distances (`classical_mds_r_d63`)

> Category: **Multivariate Analysis** | Language: **R (Base 4.x)**

## Overview

Recovers Euclidean coordinates from a distance matrix by double-centering squared distances, eigen-decomposing the Gram matrix, and retaining the leading positive components.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) eigen-decomposition of the double-centered squared-distance matrix` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- Recovered coordinates reproduce the input distances for Euclidean inputs and nonnegative eigenvalues sum to the trace.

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
