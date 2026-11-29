# Box-Cox Profile-Likelihood Transformation Parameter Estimator (`box_cox_profile_r_d62`)

> Category: **Transformation Diagnostics** | Language: **R (Base 4.x)**

## Overview

Maximises the Box-Cox profile log-likelihood over the transformation exponent, including the Jacobian term, so residual normality is improved by a data-chosen power transform of positive responses.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N * K) profile likelihood evaluation with golden-section maximisation` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Estimated exponent maximises the profile likelihood over [-2, 2] and never scores below lambda = 0 or 1.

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
