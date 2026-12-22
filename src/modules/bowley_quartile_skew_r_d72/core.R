bowley_skew <- function(x) {
  if (!is.numeric(x) || length(x) < 1L) {
    stop("expected non-empty numeric vector")
  }
  x <- as.numeric(x)
  if (any(!is.finite(x))) {
    stop("expected finite values")
  }
  qs <- as.numeric(quantile(x, probs = c(0.25, 0.5, 0.75),
                            type = 7, names = FALSE))
  q1 <- qs[1]
  q2 <- qs[2]
  q3 <- qs[3]
  denom <- q3 - q1
  skew <- if (denom <= 0) 0 else (q3 + q1 - 2 * q2) / denom
  bowley_result(q1, q2, q3, skew, length(x))
}
