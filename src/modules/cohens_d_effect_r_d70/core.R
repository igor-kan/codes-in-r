cohens_d <- function(x, y) {
  x <- as.numeric(x)
  y <- as.numeric(y)
  if (length(x) < 2L || length(y) < 2L) {
    stop("each group needs at least two observations")
  }
  if (any(!is.finite(x)) || any(!is.finite(y))) {
    stop("observations must be finite")
  }
  n1 <- length(x)
  n2 <- length(y)
  m1 <- mean(x)
  m2 <- mean(y)
  sp <- sqrt(((n1 - 1) * var(x) + (n2 - 1) * var(y)) / (n1 + n2 - 2))
  if (!is.finite(sp) || sp <= 0) {
    stop("pooled standard deviation must be positive")
  }
  d <- (m1 - m2) / sp
  mag <- if (abs(d) < 0.2) "negligible" else if (abs(d) < 0.5) "small" else
    if (abs(d) < 0.8) "medium" else "large"
  cohens_d_result(d, mag, n1, n2)
}
