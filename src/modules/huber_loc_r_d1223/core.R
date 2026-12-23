huber_location <- function(x, delta = 1.345, max_iter = 40L) {
  mu <- median(x)
  s <- mad(x)
  if (s <= 0.0) return(huber_res(mu = mu, iters = 0L, delta = delta))
  k <- delta * s
  it <- 0L
  for (step in seq_len(max_iter)) {
    it <- step
    r <- x - mu
    w <- ifelse(abs(r) <= k, 1.0, k / abs(r))
    nxt <- sum(w * x) / sum(w)
    if (abs(nxt - mu) < 1e-10) { mu <- nxt; break }
    mu <- nxt
  }
  huber_res(mu = mu, iters = it, delta = delta)
}
