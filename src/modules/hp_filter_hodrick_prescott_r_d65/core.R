hp_filter <- function(y, lambda = 1600) {
  y <- as.numeric(y)
  n <- length(y)
  if (n < 1L) {
    stop("series must be non-empty")
  }
  if (any(!is.finite(y))) {
    stop("series must be finite")
  }
  if (length(lambda) != 1L || !is.finite(lambda) || lambda < 0) {
    stop("lambda must be a non-negative scalar")
  }
  if (n < 3L) {
    trend <- y
  } else {
    D <- matrix(0.0, n - 2L, n)
    for (i in seq_len(n - 2L)) {
      D[i, i] <- 1.0
      D[i, i + 1L] <- -2.0
      D[i, i + 2L] <- 1.0
    }
    A <- diag(n) + lambda * crossprod(D)
    trend <- as.numeric(solve(A, y))
  }
  hp_filter_result(trend, y - trend, as.numeric(lambda))
}
