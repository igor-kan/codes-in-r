turning_point_test <- function(x) {
  x <- as.numeric(x)
  n <- length(x)
  if (n < 3L) {
    stop("need at least three observations")
  }
  if (any(!is.finite(x))) {
    stop("observations must be finite")
  }
  turns <- 0L
  for (i in 2:(n - 1L)) {
    left <- sign(x[i] - x[i - 1L])
    right <- sign(x[i + 1L] - x[i])
    if (left != 0 && right != 0 && left != right) {
      turns <- turns + 1L
    }
  }
  expected <- 2 * (n - 2) / 3
  variance <- (16 * n - 29) / 90
  z <- if (variance > 0) (turns - expected) / sqrt(variance) else 0.0
  turn_point_result(turns, expected, variance, z, 2 * pnorm(-abs(z)), n)
}
