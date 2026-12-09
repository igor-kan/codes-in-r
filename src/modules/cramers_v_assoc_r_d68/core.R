cramers_v_assoc <- function(table) {
  tab <- as.matrix(table)
  if (!is.numeric(tab)) {
    stop("table must be numeric")
  }
  if (any(tab < 0)) {
    stop("counts must be non-negative")
  }
  if (any(!is.finite(tab))) {
    stop("counts must be finite")
  }
  n <- sum(tab)
  if (n <= 0) {
    stop("table must contain counts")
  }
  rs <- rowSums(tab)
  cs <- colSums(tab)
  if (any(rs == 0) || any(cs == 0)) {
    stop("rows and columns must be non-empty")
  }
  k <- nrow(tab)
  r <- ncol(tab)
  expected <- outer(rs, cs) / n
  chi <- sum((tab - expected)^2 / expected)
  df <- (k - 1L) * (r - 1L)
  denom <- n * min(k - 1L, r - 1L)
  v <- if (denom > 0) sqrt(chi / denom) else 0.0
  cramers_v_result(v, chi, df, pchisq(chi, df, lower.tail = FALSE), n, k, r)
}
