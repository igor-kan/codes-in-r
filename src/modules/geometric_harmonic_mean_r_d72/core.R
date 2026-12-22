geometric_harmonic <- function(x) {
  if (!is.numeric(x) || length(x) < 1L) {
    stop("expected non-empty numeric vector")
  }
  x <- as.numeric(x)
  if (any(!is.finite(x))) {
    stop("expected finite values")
  }
  if (any(x <= 0)) {
    stop("expected strictly positive values")
  }
  n <- length(x)
  gm <- exp(mean(log(x)))
  hm <- n / sum(1 / x)
  am <- mean(x)
  ghm_result(gm, hm, am, n)
}
