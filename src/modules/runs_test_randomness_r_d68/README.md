# Wald-Wolfowitz Runs Test for Randomness (`runs_test_randomness_r_d68`)

> Category: **Nonparametric Tests** | Language: **R (Base 4.x)**

## Overview

Tests a binary sequence for serial randomness by counting the number of maximal runs, comparing that count to its exact two-symbol null expectation, and forming a continuity-free normal score and two-sided p-value.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single pass counting symbol transitions` |
| **Space Complexity** | `O(1) running run counter` |

## Mathematical & Safety Invariants

- The run count lies between one and the sequence length, swapping the two symbols preserves the count, and an all-one-symbol prefix cannot be tested.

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
