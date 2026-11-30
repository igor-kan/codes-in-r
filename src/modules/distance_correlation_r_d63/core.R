distance_correlation <- function(x, y) {
  x <- as.numeric(x)
  y <- as.numeric(y)
  if (length(x) != length(y)) {
    stop("x and y must have equal length")
  }
  n <- length(x)
  if (n < 2L) {
    stop("need at least two observations")
  }
  if (any(!is.finite(x)) || any(!is.finite(y))) {
    stop("inputs must be finite")
  }
  ax <- abs(outer(x, x, "-"))
  ay <- abs(outer(y, y, "-"))
  cx <- ax - rowMeans(ax)
  cx <- sweep(cx, 2, colMeans(ax), "-") + mean(ax)
  cy <- ay - rowMeans(ay)
  cy <- sweep(cy, 2, colMeans(ay), "-") + mean(ay)
  dcov2 <- mean(cx * cy)
  dvarx <- mean(cx * cx)
  dvary <- mean(cy * cy)
  denom <- dvarx * dvary
  if (denom > 0) {
    dc <- sqrt(max(dcov2, 0) / sqrt(denom))
    dcor <- min(1.0, max(0.0, dc))
  } else {
    dcor <- 0.0
  }
  distance_correlation_result(dcor, dcov2, dvarx, dvary, n)
}
