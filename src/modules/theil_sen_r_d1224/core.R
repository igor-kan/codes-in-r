theil_sen_fit <- function(x, y) {
  n <- length(x)
  slopes <- numeric(0)
  for (i in 1:(n - 1L)) {
    for (j in (i + 1L):n) {
      if (x[j] != x[i]) slopes <- c(slopes, (y[j] - y[i]) / (x[j] - x[i]))
    }
  }
  b1 <- median(slopes)
  b0 <- median(y - b1 * x)
  ts_fit(slope = b1, intercept = b0)
}
