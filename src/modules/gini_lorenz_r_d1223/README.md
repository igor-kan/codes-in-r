# Gini Inequality Coefficient & Lorenz Cumulative Income Share (`gini_lorenz_r_d1223`)

> Category: **Inequality Metrics** | Language: **R (Base 4.x)**

## Overview

Computes the exact population Gini index and cumulative Lorenz curve coordinates for non-negative wealth vectors.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) sorted rank weighted sum` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Uniform incomes give Gini == 0 and concentrated single-holder gives (n - 1)/n.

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
