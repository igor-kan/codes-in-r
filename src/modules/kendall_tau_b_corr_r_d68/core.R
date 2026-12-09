kendall_tau_b <- function(x, y) {
  x <- as.numeric(x)
  y <- as.numeric(y)
  n <- length(x)
  if (n != length(y)) {
    stop("x and y must have equal length")
  }
  if (n < 3L) {
    stop("need at least three paired observations")
  }
  if (any(!is.finite(x)) || any(!is.finite(y))) {
    stop("observations must be finite")
  }
  s <- 0.0
  n1 <- 0.0
  n2 <- 0.0
  for (i in seq_len(n - 1L)) {
    for (j in (i + 1L):n) {
      dx <- sign(x[j] - x[i])
      dy <- sign(y[j] - y[i])
      s <- s + dx * dy
      if (dx == 0) n1 <- n1 + 1
      if (dy == 0) n2 <- n2 + 1
    }
  }
  pairs <- n * (n - 1) / 2
  denom <- sqrt((pairs - n1) * (pairs - n2))
  tau <- if (denom > 0) s / denom else 0.0
  var_s <- n * (n - 1) * (2 * n + 5) / 18
  z <- if (var_s > 0) s / sqrt(var_s) else 0.0
  kendall_tau_b_result(tau, s, z, 2 * pnorm(-abs(z)), n, pairs)
}
