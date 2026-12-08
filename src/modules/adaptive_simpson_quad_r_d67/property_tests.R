source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(6711)
for (trial in seq_len(10)) {
  k <- 1L + (trial %% 5L)
  exact <- 1 / (k + 1)
  fit <- adaptive_simpson_quad(function(t) t^k, 0, 1)
  stopifnot(abs(fit$value - exact) < 1e-8)
  stopifnot(fit$evals > 0L)
  stopifnot(is.finite(fit$value))
  split <- 0.3
  left <- adaptive_simpson_quad(function(t) t^k, 0, split)$value
  right <- adaptive_simpson_quad(function(t) t^k, split, 1)$value
  stopifnot(abs(left + right - exact) < 1e-7)
  scaled <- adaptive_simpson_quad(function(t) 4 * t^k, 0, 1)
  stopifnot(abs(scaled$value - 4 * exact) < 1e-8)
  shifted <- adaptive_simpson_quad(function(t) t^k + 2, 0, 1)
  stopifnot(abs(shifted$value - (exact + 2)) < 1e-8)
}
odd <- adaptive_simpson_quad(function(t) t^3, -1, 1)
stopifnot(abs(odd$value) < 1e-9)
const <- adaptive_simpson_quad(function(t) rep(7, length(t)), -3, 4)
stopifnot(abs(const$value - 49) < 1e-9)
