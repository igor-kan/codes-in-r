somers_d <- function(x, y) {
  x <- as.numeric(x)
  y <- as.numeric(y)
  n <- length(x)
  if (n != length(y)) {
    stop("x and y must have equal length")
  }
  if (n < 2L) {
    stop("need at least two observations")
  }
  if (any(!is.finite(x)) || any(!is.finite(y))) {
    stop("observations must be finite")
  }
  concordant <- 0.0
  discordant <- 0.0
  tie_x <- 0.0
  tie_y <- 0.0
  for (i in seq_len(n - 1L)) {
    for (j in (i + 1L):n) {
      dx <- x[i] - x[j]
      dy <- y[i] - y[j]
      if (dx == 0 && dy == 0) {
        next
      }
      if (dx == 0) {
        tie_x <- tie_x + 1.0
        next
      }
      if (dy == 0) {
        tie_y <- tie_y + 1.0
        next
      }
      if ((dx > 0) == (dy > 0)) {
        concordant <- concordant + 1.0
      } else {
        discordant <- discordant + 1.0
      }
    }
  }
  den_yx <- concordant + discordant + tie_y
  den_xy <- concordant + discordant + tie_x
  d_yx <- if (den_yx > 0) (concordant - discordant) / den_yx else NA_real_
  d_xy <- if (den_xy > 0) (concordant - discordant) / den_xy else NA_real_
  somers_d_result(d_yx, d_xy, concordant, discordant, tie_x, tie_y)
}
