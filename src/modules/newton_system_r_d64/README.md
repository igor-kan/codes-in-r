# Numerical-Jacobian Newton System Root Solver (`newton_system_r_d64`)

> Category: **Nonlinear Systems** | Language: **R (Base 4.x)**

## Overview

Solves a two-variable nonlinear equation system by Newton iteration with central-difference Jacobian estimates, returning the root, residual, and iteration count.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) iterations with O(1) two-point derivative probes per Jacobian entry` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- Converged roots satisfy the supplied residual to tolerance and each reported residual is re-evaluated at the returned point.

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
