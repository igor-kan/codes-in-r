# Empirical ROC Curve Coordinates & Trapezoidal AUC (`roc_auc_r_d1224`)

> Category: **Classification Metrics** | Language: **R (Base 4.x)**

## Overview

Sweeps prediction scores descending to trace true-positive vs false-positive rates and integrate AUC via trapezoids.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) descending-score cumulative TPR/FPR sweep` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Perfect ranking achieves AUC == 1.0 and inverted ranking achieves AUC == 0.0.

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
