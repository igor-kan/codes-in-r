# Somers' D Asymmetric Ordinal Concordance Statistic (`somers_d_ordinal_r_d65`)

> Category: **Ordinal Association** | Language: **R (Base 4.x)**

## Overview

Measures asymmetric ordinal association between a predictor and a response by normalising the concordance difference over pairs untied on the predictor.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) pairwise concordance, discordance, and directional tie accounting` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- The coefficient stays within minus one and one, equals Kendall's tau without ties, and changes sign when the response is reversed.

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
