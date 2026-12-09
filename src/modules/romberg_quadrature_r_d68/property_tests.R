source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(6806)
for (trial in seq_len(10)) {
  k <- 1L + (trial %% 4L)
  exact <- 1 / (k + 1)
  fit <- romberg_integrate(function(t) t^k, 0, 1, levels = 6L)
  stopifnot(abs(fit$value - exact) < 1e-9)
  stopifnot(fit$evals > 0L, is.finite(fit$value))
  split <- 0.4
  left <- romberg_integrate(function(t) t^k, 0, split)$value
  right <- romberg_integrate(function(t) t^k, split, 1)$value
  stopifnot(abs(left + right - exact) < 1e-8)
  scaled <- romberg_integrate(function(t) 5 * t^k, 0, 1)
  stopifnot(abs(scaled$value - 5 * exact) < 1e-8)
  shifted <- romberg_integrate(function(t) t^k + 2, 0, 1)
  stopifnot(abs(shifted$value - (exact + 2)) < 1e-8)
}
