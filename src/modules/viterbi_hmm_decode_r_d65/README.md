# Viterbi Hidden-Markov Maximum-A-Posteriori Path Decoder (`viterbi_hmm_decode_r_d65`)

> Category: **Sequential State Estimation** | Language: **R (Base 4.x)**

## Overview

Decodes the most probable hidden state sequence from initial, transition, and emission log-probabilities by dynamic programming with back-pointer reconstruction.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(T * K^2) dynamic-programming back-pointer recursion over T observations and K states` |
| **Space Complexity** | `O(T * K)` |

## Mathematical & Safety Invariants

- The reported score is the exact log-probability of the returned path and no enumerated alternative path attains a larger score on small instances.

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
