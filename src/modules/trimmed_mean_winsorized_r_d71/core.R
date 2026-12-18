trimmed_mean_winsorized <- function(x, proportion = 0.1) {
  x <- as.numeric(x)
  if (length(x) < 1L || any(!is.finite(x))) {
    stop("expected non-empty finite numeric vector")
  }
  if (!is.numeric(proportion) || length(proportion) != 1L ||
      !is.finite(proportion) || proportion < 0 || proportion >= 0.5) {
    stop("proportion must lie in [0, 0.5)")
  }
  n <- length(x)
  k <- floor(n * proportion)
  xs <- sort(x)
  lo <- k + 1L
  hi <- n - k
  trimmed <- mean(xs[lo:hi])
  w <- xs
  if (k > 0L) {
    w[seq_len(k)] <- xs[lo]
    w[(n - k + 1L):n] <- xs[hi]
  }
  winsorized <- mean(w)
  trimmed_result(trimmed, winsorized, k, n)
}
