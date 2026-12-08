chow_test <- function(x, y, split) {
  x <- as.numeric(x)
  y <- as.numeric(y)
  n <- length(x)
  if (n != length(y)) {
    stop("x and y must have equal length")
  }
  if (n < 6L) {
    stop("need at least six observations")
  }
  if (any(!is.finite(x)) || any(!is.finite(y))) {
    stop("observations must be finite")
  }
  split <- as.integer(split)
  if (length(split) != 1L || is.na(split)) {
    stop("split must be a single index")
  }
  k <- 2L
  if (split < 3L || split > n - 3L) {
    stop("split must leave at least three observations on each side")
  }
  ssr_of <- function(xx, yy) {
    fit <- qr(cbind(1.0, xx))
    e <- qr.resid(fit, yy)
    sum(e * e)
  }
  idx1 <- seq_len(split)
  idx2 <- (split + 1L):n
  ssr_pooled <- ssr_of(x, y)
  ssr1 <- ssr_of(x[idx1], y[idx1])
  ssr2 <- ssr_of(x[idx2], y[idx2])
  ssr_segments <- ssr1 + ssr2
  df1 <- k
  df2 <- n - 2L * k
  numerator <- (ssr_pooled - ssr_segments) / df1
  denominator <- ssr_segments / df2
  if (denominator > 0) {
    f_stat <- numerator / denominator
  } else if (numerator <= 1e-14) {
    f_stat <- 0.0
  } else {
    f_stat <- Inf
  }
  p_value <- pf(f_stat, df1, df2, lower.tail = FALSE)
  chow_result(f_stat, df1, df2, ssr_pooled, ssr_segments, p_value)
}
