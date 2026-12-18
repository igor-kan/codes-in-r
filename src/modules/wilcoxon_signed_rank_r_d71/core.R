signed_rank_test <- function(differences, mu = 0) {
  d <- as.numeric(differences)
  mu <- as.numeric(mu)
  if (length(d) < 1L || any(!is.finite(d))) {
    stop("expected non-empty finite difference vector")
  }
  if (length(mu) != 1L || !is.finite(mu)) {
    stop("mu must be a single finite number")
  }
  d <- d - mu
  nonzero <- d[d != 0]
  zeros <- length(d) - length(nonzero)
  n <- length(nonzero)
  if (n == 0L) {
    return(signed_rank_result(0, 0, 0, 0L, zeros))
  }
  r <- rank(abs(nonzero), ties.method = "average")
  w_plus <- sum(r[nonzero > 0])
  w_minus <- sum(r[nonzero < 0])
  signed_rank_result(w_plus, w_minus, min(w_plus, w_minus), n, zeros)
}
