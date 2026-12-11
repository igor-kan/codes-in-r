source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(6901)
for (trial in seq_len(15)) {
  n <- 4L + trial
  x <- rnorm(n)
  y <- rnorm(n)
  fit <- goodman_gamma(x, y)
  stopifnot(fit$gamma >= -1 - 1e-12, fit$gamma <= 1 + 1e-12)
  stopifnot(fit$valid_pairs >= 0, fit$valid_pairs <= n * (n - 1) / 2)
  stopifnot(abs(goodman_gamma(y, x)$gamma - fit$gamma) < 1e-12)
  stopifnot(abs(goodman_gamma(x, -y)$gamma + fit$gamma) < 1e-12)
  stopifnot(abs(goodman_gamma(3 * x + 1, y)$gamma - fit$gamma) < 1e-12)
  stopifnot(fit$n == n)
}
