# Discrete Shannon Entropy & Kullback-Leibler Divergence (`entropy_kl_r_d1224`)

> Category: **Information Theory** | Language: **R (Base 4.x)**

## Overview

Computes Shannon entropy H(p) in nats and KL divergence D_KL(p || q) enforcing non-negativity (Gibbs' inequality).

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K) probability simplex logarithm reduction` |
| **Space Complexity** | `O(1)` |

## Mathematical & Safety Invariants

- D_KL(p || p) == 0 and D_KL(p || q) >= 0 across all valid distributions.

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
