# Discrete Plug-In Mutual Information and Marginal Entropies (`mutual_information_discrete_r_d72`)

> Category: **Information Theory** | Language: **R (Base 4.x)**

## Overview

Computes plug-in mutual information between two discrete vectors in natural-log units from the empirical joint frequency table and both marginal empirical entropies.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N + Kx * Ky) contingency histogram and entropy accumulation` |
| **Space Complexity** | `O(Kx * Ky) joint frequency table` |

## Mathematical & Safety Invariants

- Mutual information is nonnegative and bounded above by the smaller marginal entropy.
- Mutual information is symmetric in its two arguments and invariant under relabeling.
- A one-to-one deterministic relation attains mutual information equal to either marginal entropy.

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
