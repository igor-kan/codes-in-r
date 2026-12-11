# Turning Point Test for Serial Randomness (`turning_point_test_r_d69`)

> Category: **Nonparametric Tests** | Language: **R (Base 4.x)**

## Overview

Counts local maxima and minima in a time-ordered series, compares the count to its asymptotic null expectation and variance under independence, and reports a two-sided normal p-value.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single pass over consecutive differences` |
| **Space Complexity** | `O(1) running turn counter` |

## Mathematical & Safety Invariants

- The turn count lies between zero and N minus two, and it is unchanged when the series is reversed, negated, or positively rescaled.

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
