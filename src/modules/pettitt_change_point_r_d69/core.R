pettitt_change_point <- function(x) {
  x <- as.numeric(x)
  n <- length(x)
  if (n < 3L) {
    stop("need at least three observations")
  }
  if (any(!is.finite(x))) {
    stop("observations must be finite")
  }
  stat <- 0.0
  cp <- 1L
  for (t in seq_len(n - 1L)) {
    s <- 0.0
    for (i in seq_len(t)) {
      for (j in (t + 1L):n) {
        s <- s + sign(x[i] - x[j])
      }
    }
    if (abs(s) > stat) {
      stat <- abs(s)
      cp <- t
    }
  }
  denom <- as.numeric(n)^3 + as.numeric(n)^2
  p <- if (denom > 0) 2 * exp(-6 * stat^2 / denom) else 1.0
  if (p > 1) p <- 1.0
  pettitt_result(stat, cp, p, n)
}
