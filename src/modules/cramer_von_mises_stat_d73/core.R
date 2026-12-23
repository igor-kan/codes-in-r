cramer_von_mises_normal <- function(x) {
  if (!is.numeric(x) || length(x) < 1L) {
    stop("expected non-empty numeric vector")
  }
  x <- as.numeric(x)
  if (any(!is.finite(x))) {
    stop("expected finite values")
  }
  n <- length(x)
  u <- sort(pnorm(x))
  i <- seq_len(n)
  stat <- 1 / (12 * n) + sum((u - (2 * i - 1) / (2 * n))^2)
  cvm_result(stat, n, mean(u))
}
