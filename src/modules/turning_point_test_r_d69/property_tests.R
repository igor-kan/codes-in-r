source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(6903)
for (trial in seq_len(20)) {
  n <- 5L + trial
  x <- rnorm(n)
  fit <- turning_point_test(x)
  stopifnot(fit$turns >= 0L, fit$turns <= n - 2L)
  stopifnot(fit$p_value >= 0, fit$p_value <= 1)
  stopifnot(fit$n == n)
  stopifnot(abs(fit$expected - 2 * (n - 2) / 3) < 1e-12)
  stopifnot(turning_point_test(rev(x))$turns == fit$turns)
  stopifnot(turning_point_test(-x)$turns == fit$turns)
  stopifnot(turning_point_test(5 * x + 2)$turns == fit$turns)
}
