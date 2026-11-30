bradley_terry <- function(wins, max_iter = 2000L, tol = 1e-10) {
  w <- as.matrix(wins)
  if (!is.numeric(w)) {
    stop("wins must be numeric")
  }
  if (nrow(w) != ncol(w)) {
    stop("wins must be a square matrix")
  }
  n <- nrow(w)
  if (n < 2L) {
    stop("need at least two players")
  }
  if (any(!is.finite(w)) || any(w < 0)) {
    stop("wins must be finite and nonnegative")
  }
  diag(w) <- 0.0
  games <- w + t(w)
  wins_i <- rowSums(w)
  p <- rep(1.0 / n, n)
  loglik <- function(pp) {
    s <- 0.0
    for (i in seq_len(n - 1L)) {
      for (j in (i + 1L):n) {
        total <- games[i, j]
        if (total > 0) {
          s <- s + w[i, j] * log(pp[i] / (pp[i] + pp[j]))
          s <- s + w[j, i] * log(pp[j] / (pp[i] + pp[j]))
        }
      }
    }
    s
  }
  it <- 0L
  for (step in seq_len(max_iter)) {
    it <- step
    denom <- numeric(n)
    for (i in seq_len(n)) {
      acc <- 0.0
      for (j in seq_len(n)) {
        if (j != i && games[i, j] > 0) {
          acc <- acc + games[i, j] / (p[i] + p[j])
        }
      }
      denom[i] <- acc
    }
    newp <- ifelse(denom > 0, wins_i / denom, 0.0)
    newp[!is.finite(newp)] <- 0.0
    newp <- pmax(newp, 1e-12)
    total <- sum(newp)
    if (!is.finite(total) || total <= 0) {
      break
    }
    newp <- newp / total
    delta <- max(abs(newp - p))
    p <- newp
    if (delta < tol) {
      break
    }
  }
  bradley_terry_result(p, loglik(p), it, wins_i)
}
