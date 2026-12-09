source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(6807)
for (trial in seq_len(20)) {
  n <- 10L + trial
  x <- rbinom(n, 1, 0.5)
  if (all(x == x[1])) next
  fit <- runs_test_randomness(x)
  stopifnot(fit$runs >= 1L, fit$runs <= n)
  stopifnot(fit$n1 + fit$n2 == n)
  stopifnot(fit$p_value >= 0, fit$p_value <= 1)
  stopifnot(fit$expected >= 1)
  stopifnot(abs(fit$z - (fit$runs - fit$expected) / sqrt(fit$var)) < 1e-12)
  flipped <- runs_test_randomness(1 - x)
  stopifnot(flipped$runs == fit$runs)
  stopifnot(abs(flipped$z - fit$z) < 1e-12)
}
