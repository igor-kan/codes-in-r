# Holm Step-Down Bonferroni Familywise Error Adjustment (`holm_bonferroni_adjust_d73`)

> Category: **Multiple Testing** | Language: **R (Base 4.x)**

## Overview

Adjusts a vector of raw p-values with the Holm step-down procedure by multiplying ordered p-values by decreasing multiplicity and enforcing a monotone running maximum.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(M log M) p-value ordering and monotone running maximum` |
| **Space Complexity** | `O(M) sorted order and adjusted value vectors` |

## Mathematical & Safety Invariants

- Every adjusted p-value is at least its raw p-value and at most one.
- Adjusted p-values are nondecreasing along the sorted order of raw p-values.
- Permuting the input permutes the adjusted output identically.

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
