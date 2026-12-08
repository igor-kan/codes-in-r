# Fisher Z-Transform Correlation Confidence Interval (`fisher_z_correlation_ci_r_d67`)

> Category: **Statistical Inference** | Language: **R (Base 4.x)**

## Overview

Estimates the Pearson correlation between two paired samples, maps it to the additive Fisher z scale, and builds an exact variance-stabilised confidence interval and a large-sample test of zero correlation before mapping the limits back through the hyperbolic tangent.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) Pearson correlation with O(1) Fisher z interval and test` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The point estimate equals the sample correlation and the reported interval always contains the estimate whenever the correlation is strictly interior.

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
