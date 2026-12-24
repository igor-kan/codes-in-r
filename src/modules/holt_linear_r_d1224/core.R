holt_smooth <- function(y, alpha = 0.5, beta = 0.4) {
  n <- length(y)
  l <- numeric(n); b <- numeric(n)
  l[1] <- y[1]; b[1] <- y[2] - y[1]
  for (t in 2:n) {
    l[t] <- alpha * y[t] + (1.0 - alpha) * (l[t - 1] + b[t - 1])
    b[t] <- beta * (l[t] - l[t - 1]) + (1.0 - beta) * b[t - 1]
  }
  holt_fit(level = l, trend = b, forecast_1 = l[n] + b[n])
}
