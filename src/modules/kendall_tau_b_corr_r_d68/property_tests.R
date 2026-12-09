source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(6802)
for (trial in seq_len(15)) {
  n <- 5L + trial
  x <- rnorm(n)
  y <- runif(1, -2, 2) * x + rnorm(n)
  fit <- kendall_tau_b(x, y)
  stopifnot(fit$tau >= -1 - 1e-12, fit$tau <= 1 + 1e-12)
  stopifnot(fit$p_value >= 0, fit$p_value <= 1)
  stopifnot(abs(kendall_tau_b(y, x)$tau - fit$tau) < 1e-12)
  stopifnot(abs(kendall_tau_b(x, -y)$tau + fit$tau) < 1e-12)
  stopifnot(abs(kendall_tau_b(2 * x - 3, y)$tau - fit$tau) < 1e-12)
  stopifnot(fit$n == n, fit$pairs == n * (n - 1) / 2)
}
