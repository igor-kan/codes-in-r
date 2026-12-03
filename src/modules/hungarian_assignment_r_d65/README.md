# Hungarian Minimum-Cost Assignment Potentials Solver (`hungarian_assignment_r_d65`)

> Category: **Combinatorial Optimization** | Language: **R (Base 4.x)**

## Overview

Finds the minimum-cost perfect matching of workers to jobs by augmenting shortest alternating paths while maintaining dual row and column potentials.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) augmenting-path dual-potential updates on a square cost matrix` |
| **Space Complexity** | `O(N^2)` |

## Mathematical & Safety Invariants

- The returned column assignment is a permutation and its summed cost is never below the optimal permutation cost on small brute-forced instances.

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
