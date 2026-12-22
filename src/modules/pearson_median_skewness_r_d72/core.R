pearson_median_skew <- function(x) {
  if (!is.numeric(x) || length(x) < 1L) {
    stop("expected non-empty numeric vector")
  }
  x <- as.numeric(x)
  if (any(!is.finite(x))) {
    stop("expected finite values")
  }
  n <- length(x)
  m <- mean(x)
  med <- median(x)
  s <- if (n > 1L) sd(x) else 0
  skew <- if (n < 2L || s <= 0) 0 else 3 * (m - med) / s
  pms_result(skew, m, med, s, n)
}
