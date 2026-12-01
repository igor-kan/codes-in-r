kendall_w_concordance <- function(scores) {
  s <- as.matrix(scores)
  if (!is.numeric(s)) {
    stop("scores must be numeric")
  }
  n <- nrow(s)
  m <- ncol(s)
  if (n < 2L || m < 2L) {
    stop("need at least two items and two judges")
  }
  if (any(!is.finite(s))) {
    stop("scores must be finite")
  }
  ranks <- apply(s, 2L, rank, ties.method = "average")
  rank_sums <- rowSums(ranks)
  total <- sum((rank_sums - mean(rank_sums))^2)
  tie_sum <- 0.0
  for (j in seq_len(m)) {
    counts <- table(ranks[, j])
    tie_sum <- tie_sum + sum(counts^3 - counts)
  }
  denom <- m^2 * (n^3 - n) - m * tie_sum
  if (denom <= 0) {
    stop("degenerate rank configuration")
  }
  w <- 12.0 * total / denom
  w <- min(1.0, max(0.0, w))
  kendall_w_result(as.numeric(w), as.numeric(total), as.integer(n), as.integer(m))
}
