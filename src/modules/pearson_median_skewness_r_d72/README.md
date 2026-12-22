# Pearson Second Median-Based Skewness Coefficient (`pearson_median_skewness_r_d72`)

> Category: **Descriptive Statistics** | Language: **R (Base 4.x)**

## Overview

Computes the second Pearson skewness coefficient as three times the difference between the arithmetic mean and sample median divided by the sample standard deviation.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) median selection plus O(N) mean and variance passes` |
| **Space Complexity** | `O(N) working vector` |

## Mathematical & Safety Invariants

- The coefficient is zero for every symmetric sample and every constant sample.
- Adding a constant or multiplying by a positive scale leaves the coefficient unchanged.
- Negating all observations negates the coefficient.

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
