# Kaplan-Meier Product-Limit Survival Curve with Greenwood Errors (`kaplan_meier_r_d62`)

> Category: **Survival Analysis** | Language: **R (Base 4.x)**

## Overview

Estimates the survival function from right-censored observations using the product-limit form, accumulating Greenwood variance for pointwise standard errors and reporting the median survival time.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) risk-set sweep with cumulative product survival updates` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Survival estimates are non-increasing in [0, 1] and remain constant across censoring-only times.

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
