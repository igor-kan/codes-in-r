goodman_gamma <- function(x, y) {
  x <- as.numeric(x)
  y <- as.numeric(y)
  n <- length(x)
  if (n != length(y)) {
    stop("x and y must have equal length")
  }
  if (n < 3L) {
    stop("need at least three paired observations")
  }
  if (any(!is.finite(x)) || any(!is.finite(y))) {
    stop("observations must be finite")
  }
  concordant <- 0.0
  discordant <- 0.0
  for (i in seq_len(n - 1L)) {
    for (j in (i + 1L):n) {
      dx <- sign(x[j] - x[i])
      dy <- sign(y[j] - y[i])
      if (dx != 0 && dy != 0) {
        if (dx == dy) {
          concordant <- concordant + 1.0
        } else {
          discordant <- discordant + 1.0
        }
      }
    }
  }
  valid <- concordant + discordant
  gamma <- if (valid > 0) (concordant - discordant) / valid else 0.0
  gkg_result(gamma, concordant, discordant, valid, n)
}
