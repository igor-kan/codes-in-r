# Welford Single-Pass Online Mean & Sample Variance Accumulator (`welford_online_r_d1223`)

> Category: **Streaming Statistics** | Language: **R (Base 4.x)**

## Overview

Updates running mean and sum of squared deviations M2 online avoiding catastrophic cancellation on large-offset streams.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) cancellation-free recurrence` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Matches Base-R mean() and var() even when offset is 1e9.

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
