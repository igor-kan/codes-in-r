# Bandt-Pompe Ordinal Permutation Entropy (`permutation_entropy_bandt_pompe_r_d66`)

> Category: **Nonlinear Time Series** | Language: **R (Base 4.x)**

## Overview

Quantifies the complexity of a time series by counting the ordinal rank patterns of delay-embedded windows and evaluating the Shannon entropy of the resulting pattern distribution, optionally normalised by the logarithm of the pattern count.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * M log M) sliding ordinal pattern extraction over an embedding window` |
| **Space Complexity** | `O(M!)` |

## Mathematical & Safety Invariants

- Entropy is non-negative and attains zero exactly when every embedding window shares one ordinal pattern, as for monotone or constant series.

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
