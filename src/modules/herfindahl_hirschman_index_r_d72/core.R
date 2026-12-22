herfindahl_index <- function(x) {
  if (!is.numeric(x) || length(x) < 1L) {
    stop("expected non-empty numeric vector")
  }
  x <- as.numeric(x)
  if (any(!is.finite(x))) {
    stop("expected finite values")
  }
  if (any(x < 0)) {
    stop("expected nonnegative weights")
  }
  total <- sum(x)
  if (total <= 0) {
    stop("total weight must be positive")
  }
  n <- length(x)
  shares <- x / total
  hhi <- sum(shares * shares)
  hhi_result(hhi, 1 / hhi, n, total)
}
