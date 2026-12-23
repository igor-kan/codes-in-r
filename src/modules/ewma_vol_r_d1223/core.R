ewma_volatility <- function(returns, lambda = 0.94) {
  n <- length(returns)
  v <- numeric(n)
  v[1] <- returns[1]^2
  for (i in 2:n) {
    v[i] <- lambda * v[i - 1] + (1.0 - lambda) * (returns[i - 1]^2)
  }
  ewma_res(variance = v, vol = sqrt(v), lambda = lambda)
}
