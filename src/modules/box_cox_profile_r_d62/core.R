box_cox_loglik <- function(y, lambda) {
  n <- length(y)
  if (abs(lambda) < 1e-10) {
    z <- log(y)
  } else {
    z <- (y^lambda - 1.0) / lambda
  }
  rss <- sum((z - mean(z))^2)
  if (!is.finite(rss) || rss <= 0) {
    return(-Inf)
  }
  -0.5 * n * log(rss / n) + (lambda - 1.0) * sum(log(y))
}

box_cox_fit <- function(y, lower = -2.0, upper = 2.0) {
  if (!is.numeric(y)) {
    stop("y must be numeric")
  }
  if (length(y) < 2L) {
    stop("need at least two observations")
  }
  if (any(!is.finite(y)) || any(y <= 0)) {
    stop("y must be positive and finite")
  }
  objective <- function(lam) box_cox_loglik(y, lam)
  opt <- stats::optimize(objective, interval = c(lower, upper), maximum = TRUE)
  box_cox_result(opt$maximum, opt$objective, length(y))
}
