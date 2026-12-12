source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(7001)
for (trial in seq_len(20)) {
  n <- 6L + trial
  x <- rnorm(n)
  y <- rnorm(n) + 0.5
  fit <- cohens_d(x, y)
  sp <- sqrt(((n - 1) * var(x) + (n - 1) * var(y)) / (2 * n - 2))
  ref <- (mean(x) - mean(y)) / sp
  stopifnot(abs(fit$d - ref) < 1e-9)
  stopifnot(abs(cohens_d(y, x)$d + fit$d) < 1e-9)
  stopifnot(abs(cohens_d(x + 10, y + 10)$d - fit$d) < 1e-9)
  stopifnot(abs(cohens_d(3 * x, 3 * y)$d - fit$d) < 1e-9)
  stopifnot(fit$magnitude %in% c("negligible", "small", "medium", "large"))
  stopifnot(fit$n1 == n, fit$n2 == n)
}
