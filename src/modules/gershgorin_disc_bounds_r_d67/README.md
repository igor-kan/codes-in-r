# Gershgorin Circle Eigenvalue Bounds (`gershgorin_disc_bounds_r_d67`)

> Category: **Numerical Linear Algebra** | Language: **R (Base 4.x)**

## Overview

Locates every eigenvalue of a square matrix inside the union of its Gershgorin discs by reporting each diagonal centre, its off-diagonal absolute row radius, and the enclosing real interval spanned by the outermost disc edges.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) row off-diagonal absolute sums` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- All radii are non-negative, every diagonal entry lies inside the enclosing interval, and for symmetric matrices every computed eigenvalue falls within the reported bounds.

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
