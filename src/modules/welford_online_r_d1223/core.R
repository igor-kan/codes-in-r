welford_reduce <- function(x) {
  n <- 0L
  mu <- 0.0
  m2 <- 0.0
  for (v in as.numeric(x)) {
    n <- n + 1L
    delta <- v - mu
    mu <- mu + delta / n
    delta2 <- v - mu
    m2 <- m2 + delta * delta2
  }
  welford_state(n = n, mean = mu, m2 = m2, sample_var = if (n > 1L) m2 / (n - 1L) else 0.0)
}
