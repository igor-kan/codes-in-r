brier_score_decompose <- function(p, y) {
  if (!is.numeric(p) || !is.numeric(y) || length(p) < 1L || length(p) != length(y)) {
    stop("expected equal-length non-empty numeric vectors")
  }
  p <- as.numeric(p)
  y <- as.numeric(y)
  if (any(!is.finite(p)) || any(!is.finite(y))) {
    stop("expected finite inputs")
  }
  if (any(p < 0 | p > 1)) {
    stop("probabilities must lie in [0, 1]")
  }
  if (any(y != 0 & y != 1)) {
    stop("outcomes must be binary 0/1")
  }
  n <- length(y)
  brier <- mean((p - y)^2)
  o_bar <- mean(y)
  uncertainty <- o_bar * (1 - o_bar)
  lvls <- sort(unique(p))
  rel <- 0
  res <- 0
  for (v in lvls) {
    idx <- which(p == v)
    wk <- length(idx) / n
    pk <- mean(p[idx])
    ok <- mean(y[idx])
    rel <- rel + wk * (pk - ok)^2
    res <- res + wk * (ok - o_bar)^2
  }
  brier_result(brier, rel, res, uncertainty, n)
}
