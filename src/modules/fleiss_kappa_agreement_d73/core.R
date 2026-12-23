fleiss_kappa <- function(counts) {
  if (!is.matrix(counts) || nrow(counts) < 1L || ncol(counts) < 2L) {
    stop("expected subjects-by-categories count matrix with at least two categories")
  }
  if (!is.numeric(counts)) {
    stop("counts must be numeric")
  }
  counts <- as.matrix(counts)
  if (any(!is.finite(counts))) {
    stop("expected finite counts")
  }
  if (any(counts < 0)) {
    stop("counts must be nonnegative")
  }
  if (any(abs(counts - round(counts)) > 1e-9)) {
    stop("counts must be integers")
  }
  row_totals <- rowSums(counts)
  m <- row_totals[1]
  if (any(abs(row_totals - m) > 1e-9)) {
    stop("all subjects must have the same rater total")
  }
  if (m < 2) {
    stop("at least two raters are required")
  }
  n <- nrow(counts)
  p_i <- numeric(n)
  for (i in seq_len(n)) {
    p_i[i] <- (sum(counts[i, ]^2) - m) / (m * (m - 1))
  }
  p_bar <- mean(p_i)
  p_j <- colSums(counts) / (n * m)
  p_e <- sum(p_j * p_j)
  kappa <- if (1 - p_e <= 1e-12) 1 else (p_bar - p_e) / (1 - p_e)
  fleiss_result(kappa, p_bar, p_e, n, m, ncol(counts))
}
