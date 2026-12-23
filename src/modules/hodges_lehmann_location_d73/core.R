hodges_lehmann <- function(x) {
  if (!is.numeric(x) || length(x) < 1L) {
    stop("expected non-empty numeric vector")
  }
  x <- as.numeric(x)
  if (any(!is.finite(x))) {
    stop("expected finite values")
  }
  n <- length(x)
  npair <- as.integer(n * (n + 1L) / 2L)
  w <- numeric(npair)
  pos <- 0L
  for (i in seq_len(n)) {
    for (j in i:n) {
      pos <- pos + 1L
      w[pos] <- 0.5 * (x[i] + x[j])
    }
  }
  hl_result(median(w), n, npair)
}
