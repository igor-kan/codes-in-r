# Exact Cooperative-Game Shapley Value Enumeration (`shapley_value_game_r_d65`)

> Category: **Coalitional Game Theory** | Language: **R (Base 4.x)**

## Overview

Computes exact Shapley values from a characteristic function over all coalitions by averaging each player's marginal contribution over every ordering via subset weights.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * 2^N) subset enumeration with factorial marginal-contribution weights` |
| **Space Complexity** | `O(2^N)` |

## Mathematical & Safety Invariants

- The values satisfy efficiency (they sum to the grand-coalition surplus), a null player receives zero, and an additive game returns its own weights.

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
