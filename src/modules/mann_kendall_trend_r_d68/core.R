mann_kendall_trend <- function(x, t = seq_along(x)) {
  x <- as.numeric(x)
  t <- as.numeric(t)
  n <- length(x)
  if (n != length(t)) {
    stop("x and t must have equal length")
  }
  if (n < 3L) {
    stop("need at least three observations")
  }
  if (any(!is.finite(x)) || any(!is.finite(t))) {
    stop("observations must be finite")
  }
  s <- 0.0
  for (i in seq_len(n - 1L)) {
    for (j in (i + 1L):n) {
      s <- s + sign(x[j] - x[i])
    }
  }
  counts <- as.numeric(table(x))
  tie_term <- sum(counts * (counts - 1) * (2 * counts + 5))
  var_s <- (n * (n - 1) * (2 * n + 5) - tie_term) / 18
  tau <- if (n > 1L) s / (0.5 * n * (n - 1)) else 0.0
  z <- 0.0
  if (var_s > 0) {
    if (s > 0) {
      z <- (s - 1) / sqrt(var_s)
    } else if (s < 0) {
      z <- (s + 1) / sqrt(var_s)
    }
  }
  mann_kendall_result(s, tau, var_s, z, 2 * pnorm(-abs(z)), n)
}
