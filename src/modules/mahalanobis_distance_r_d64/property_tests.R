source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(5150)
for (trial in seq_len(12)) {
  n <- 8 + (trial %% 6)
  d <- 1 + (trial %% 4)
  x <- matrix(rnorm(n * d), n, d)
  fit <- mahalanobis_distances(x)
  stopifnot(all(fit$distances >= 0))
  stopifnot(abs(sum((fit$distances)^2) - sum(fit$squared)) < 1e-9)
  mu <- colMeans(x)
  cvm <- stats::cov(x)
  inv <- solve(cvm)
  ref <- numeric(n)
  for (i in seq_len(n)) {
    diff <- x[i, ] - mu
    ref[i] <- sqrt(as.numeric(t(diff) %*% inv %*% diff))
  }
  stopifnot(max(abs(ref - fit$distances)) < 1e-8)
  A <- matrix(rnorm(d * d), d, d)
  while (abs(det(A)) < 0.2) {
    A <- matrix(rnorm(d * d), d, d)
  }
  offset <- rnorm(d)
  y <- x %*% A + matrix(rep(offset, each = n), n, d)
  moved <- mahalanobis_distances(y)
  stopifnot(max(abs(moved$distances - fit$distances)) < 1e-6)
}
