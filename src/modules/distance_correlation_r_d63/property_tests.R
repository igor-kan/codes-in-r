source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
dc_reference <- function(x, y) {
  n <- length(x)
  ax <- matrix(0.0, n, n)
  ay <- matrix(0.0, n, n)
  for (i in seq_len(n)) {
    for (j in seq_len(n)) {
      ax[i, j] <- abs(x[i] - x[j])
      ay[i, j] <- abs(y[i] - y[j])
    }
  }
  cx <- ax - outer(rowMeans(ax), rep(1.0, n)) -
    outer(rep(1.0, n), colMeans(ax)) + mean(ax)
  cy <- ay - outer(rowMeans(ay), rep(1.0, n)) -
    outer(rep(1.0, n), colMeans(ay)) + mean(ay)
  d2 <- mean(cx * cy)
  vx <- mean(cx * cx)
  vy <- mean(cy * cy)
  if (vx * vy > 0) sqrt(max(d2, 0) / sqrt(vx * vy)) else 0.0
}
set.seed(11)
for (trial in seq_len(8)) {
  x <- rnorm(12)
  y <- rnorm(12)
  fit <- distance_correlation(x, y)
  stopifnot(abs(fit$dcor - dc_reference(x, y)) < 1e-12)
  stopifnot(fit$dcor >= 0.0, fit$dcor <= 1.0)
  stopifnot(abs(fit$dcor - distance_correlation(y, x)$dcor) < 1e-12)
}
lin <- distance_correlation(c(0, 1, 2, 4), c(3, 5, 7, 11))
stopifnot(abs(lin$dcor - 1.0) < 1e-12)
