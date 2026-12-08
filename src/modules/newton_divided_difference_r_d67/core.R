newton_interpolate <- function(x, y, at) {
  x <- as.numeric(x)
  y <- as.numeric(y)
  at <- as.numeric(at)
  n <- length(x)
  if (n != length(y)) {
    stop("x and y must have equal length")
  }
  if (n < 1L) {
    stop("need at least one node")
  }
  if (length(at) < 1L) {
    stop("at must be non-empty")
  }
  if (any(!is.finite(x)) || any(!is.finite(y)) || any(!is.finite(at))) {
    stop("all values must be finite")
  }
  if (anyDuplicated(x) > 0L) {
    stop("abscissae must be distinct")
  }
  coef <- y
  if (n >= 2L) {
    for (j in seq_len(n - 1L)) {
      for (i in n:(j + 1L)) {
        coef[i] <- (coef[i] - coef[i - 1L]) / (x[i] - x[i - j])
      }
    }
  }
  eval_newton <- function(t) {
    acc <- coef[n]
    if (n >= 2L) {
      for (i in (n - 1L):1L) {
        acc <- acc * (t - x[i]) + coef[i]
      }
    }
    acc
  }
  newton_dd_result(coef, vapply(at, eval_newton, numeric(1)), n)
}
