rank_biserial_effect <- function(x, y) {
  if (!is.numeric(x) || !is.numeric(y) || length(x) < 1L || length(y) < 1L) {
    stop("expected two non-empty numeric groups")
  }
  x <- as.numeric(x)
  y <- as.numeric(y)
  if (any(!is.finite(x)) || any(!is.finite(y))) {
    stop("expected finite observations")
  }
  n1 <- length(x)
  n2 <- length(y)
  pooled <- c(x, y)
  r <- rank(pooled, ties.method = "average")
  u_stat <- sum(r[seq_len(n1)]) - n1 * (n1 + 1) / 2
  rb <- 2 * u_stat / (n1 * n2) - 1
  rb_result(u_stat, rb, n1, n2)
}
