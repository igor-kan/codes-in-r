holm_bonferroni <- function(p) {
  if (!is.numeric(p) || length(p) < 1L) {
    stop("expected non-empty numeric p-values")
  }
  p <- as.numeric(p)
  if (any(!is.finite(p)) || any(p < 0 | p > 1)) {
    stop("p-values must be finite and lie in [0, 1]")
  }
  m <- length(p)
  ord <- order(p)
  adj_sorted <- numeric(m)
  running <- 0
  for (k in seq_len(m)) {
    val <- (m - k + 1) * p[ord[k]]
    if (val > running) running <- val
    adj_sorted[k] <- min(1, running)
  }
  adj <- numeric(m)
  adj[ord] <- adj_sorted
  holm_result(adj, p, m)
}
