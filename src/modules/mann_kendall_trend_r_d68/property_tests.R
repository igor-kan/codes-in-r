source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(6803)
for (trial in seq_len(15)) {
  n <- 4L + trial
  x <- rnorm(n)
  fit <- mann_kendall_trend(x)
  stopifnot(fit$s >= -n * (n - 1) / 2, fit$s <= n * (n - 1) / 2)
  stopifnot(fit$tau >= -1 - 1e-12, fit$tau <= 1 + 1e-12)
  stopifnot(fit$p_value >= 0, fit$p_value <= 1)
  stopifnot(fit$var_s >= 0)
  stopifnot(mann_kendall_trend(rev(x))$s == -fit$s)
  stopifnot(abs(mann_kendall_trend(3 * x + 1)$s - fit$s) < 1e-12)
}
