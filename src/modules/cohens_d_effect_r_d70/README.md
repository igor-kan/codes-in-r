# Cohen's d Standardized Mean Difference (`cohens_d_effect_r_d70`)

> Category: **Effect Size** | Language: **R (Base 4.x)**

## Overview

Quantifies the standardized difference between two group means by dividing the mean gap by the pooled within-group standard deviation, then labelling the magnitude with the conventional negligible to large thresholds.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) two-pass mean and pooled variance estimation` |
| **Space Complexity** | `O(1) running aggregates` |

## Mathematical & Safety Invariants

- Swapping the two groups negates the effect size.
- Shifting both groups by a constant leaves the effect size unchanged.
- Scaling both groups by a positive constant leaves the effect size unchanged.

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
