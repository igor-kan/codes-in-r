source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(6709)
lagrange_eval <- function(x, y, t) {
  n <- length(x)
  sum(y * vapply(seq_len(n), function(j) {
    idx <- setdiff(seq_len(n), j)
    prod((t - x[idx]) / (x[j] - x[idx]))
  }, numeric(1)))
}
for (trial in seq_len(12)) {
  n <- 2L + (trial %% 6L)
  x <- sort(runif(n, -3, 3))
  while (any(diff(x) < 1e-6)) {
    x <- sort(runif(n, -3, 3))
  }
  y <- rnorm(n)
  at <- runif(4L, -3, 3)
  fit <- newton_interpolate(x, y, at)
  stopifnot(length(fit$coef) == n, length(fit$values) == 4L)
  stopifnot(max(abs(newton_interpolate(x, y, x)$values - y)) < 1e-8)
  stopifnot(max(abs(fit$values - vapply(at, function(t) lagrange_eval(x, y, t), numeric(1)))) < 1e-7)
  shifted <- newton_interpolate(x, y + 10, at)
  stopifnot(max(abs(shifted$values - (fit$values + 10))) < 1e-8)
  stopifnot(abs(shifted$coef[1] - (fit$coef[1] + 10)) < 1e-8)
  stopifnot(max(abs(shifted$coef[-1] - fit$coef[-1])) < 1e-8)
  rescaled <- newton_interpolate(x, -2 * y, at)
  stopifnot(max(abs(rescaled$values + 2 * fit$values)) < 1e-7)
  stopifnot(max(abs(rescaled$coef + 2 * fit$coef)) < 1e-7)
}
