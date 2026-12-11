# Lomb-Scargle Uneven-Sampling Periodogram (`lomb_scargle_periodogram_r_d69`)

> Category: **Spectral Analysis** | Language: **R (Base 4.x)**

## Overview

Builds the Lomb-Scargle power spectrum for irregularly sampled observations by projecting the centred signal onto phase-shifted cosines and sines at each trial frequency, returning the frequency with the largest normalised power.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(F * N) trigonometric projections across F trial frequencies` |
| **Space Complexity** | `O(F + N) frequency grid and phase vectors` |

## Mathematical & Safety Invariants

- All periodogram powers are non-negative, the reported peak is the grid maximum, and the spectrum is unchanged by shifting or positively rescaling the signal.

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
