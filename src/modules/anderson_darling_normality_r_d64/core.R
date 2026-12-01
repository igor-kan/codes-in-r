ad_normality <- function(x) {
  x <- as.numeric(x)
  n <- length(x)
  if (n < 3L) {
    stop("need at least three observations")
  }
  if (any(!is.finite(x))) {
    stop("observations must be finite")
  }
  s <- sd(x)
  if (!is.finite(s) || s <= 0) {
    stop("sample variance must be strictly positive")
  }
  z <- sort((x - mean(x)) / s)
  p <- pnorm(z)
  p <- pmin(pmax(p, 1e-15), 1.0 - 1e-15)
  idx <- seq_len(n)
  a2 <- -n - sum((2.0 * idx - 1.0) * (log(p) + log(1.0 - rev(p)))) / n
  ad_normality_result(as.numeric(a2), as.numeric(a2 * (1.0 + 0.75 / n + 2.25 / n^2)))
}
