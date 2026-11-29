theil_sen_fit <- function(x, y) {
  if (!is.numeric(x) || !is.numeric(y)) {
    stop("x and y must be numeric")
  }
  if (length(x) != length(y)) {
    stop("x and y must have equal length")
  }
  n <- length(x)
  if (n < 2L) {
    stop("at least two observations are required")
  }
  slopes <- numeric(0)
  for (i in seq_len(n - 1L)) {
    for (j in (i + 1L):n) {
      dx <- x[j] - x[i]
      if (dx != 0) {
        slopes <- c(slopes, (y[j] - y[i]) / dx)
      }
    }
  }
  if (length(slopes) == 0L) {
    stop("all x values are identical")
  }
  slope <- stats::median(slopes)
  intercept <- stats::median(y - slope * x)
  theil_sen_result(slope, intercept, length(slopes))
}
