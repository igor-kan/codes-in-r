granger_causality <- function(x, y, lag = 1L) {
  x <- as.numeric(x)
  y <- as.numeric(y)
  if (length(x) != length(y)) {
    stop("x and y must have equal length")
  }
  n <- length(x)
  lag <- as.integer(lag)
  if (lag < 1L) {
    stop("lag must be at least one")
  }
  if (n <= 2L * lag + 1L) {
    stop("series too short for requested lag")
  }
  if (any(!is.finite(x)) || any(!is.finite(y))) {
    stop("inputs must be finite")
  }
  nobs <- n - lag
  xr <- matrix(1.0, nobs, lag + 1L)
  xu <- matrix(1.0, nobs, 2L * lag + 1L)
  resp <- numeric(nobs)
  for (t in seq_len(nobs)) {
    idx <- t + lag
    resp[t] <- x[idx]
    for (l in seq_len(lag)) {
      xr[t, 1L + l] <- x[idx - l]
      xu[t, 1L + l] <- x[idx - l]
      xu[t, 1L + lag + l] <- y[idx - l]
    }
  }
  fr <- stats::lm.fit(xr, resp)
  fu <- stats::lm.fit(xu, resp)
  rssr <- sum(fr$residuals^2)
  rssu <- sum(fu$residuals^2)
  df2 <- nobs - (2L * lag + 1L)
  if (df2 < 1L) {
    stop("not enough residual degrees of freedom")
  }
  if (rssu > 0) {
    fstat <- max(0.0, ((rssr - rssu) / lag) / (rssu / df2))
  } else {
    fstat <- Inf
  }
  pval <- if (is.finite(fstat)) {
    stats::pf(fstat, lag, df2, lower.tail = FALSE)
  } else {
    0.0
  }
  granger_result(fstat, pval, rssr, rssu, lag, df2, nobs)
}
