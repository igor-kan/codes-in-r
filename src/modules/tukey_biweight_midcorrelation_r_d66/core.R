tukey_biweight_midcorrelation <- function(x, y, c = 9.0) {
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
  if (length(c) != 1L || !is.finite(c) || c <= 0) {
    stop("tuning constant must be a positive scalar")
  }
  med_x <- median(x)
  med_y <- median(y)
  mad_x <- median(abs(x - med_x))
  mad_y <- median(abs(y - med_y))
  if (mad_x <= 0 || mad_y <= 0) {
    stop("both variables need a non-zero median absolute deviation")
  }
  ux <- (x - med_x) / (c * mad_x)
  uy <- (y - med_y) / (c * mad_y)
  wx <- ifelse(abs(ux) < 1.0, (1.0 - ux * ux)^2, 0.0)
  wy <- ifelse(abs(uy) < 1.0, (1.0 - uy * uy)^2, 0.0)
  ax <- (x - med_x) * wx
  ay <- (y - med_y) * wy
  denom <- sqrt(sum(ax * ax) * sum(ay * ay))
  if (!is.finite(denom) || denom <= 0) {
    stop("degenerate biweight scale")
  }
  bicor_result(sum(ax * ay) / denom, med_x, med_y, sum(wx > 0 & wy > 0))
}
