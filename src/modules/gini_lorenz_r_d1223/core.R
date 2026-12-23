compute_gini <- function(x) {
  xs <- sort(as.numeric(x))
  n <- length(xs)
  idx <- seq_len(n)
  g <- sum((2.0 * idx - n - 1.0) * xs) / (n * sum(xs))
  gini_obj(gini = g, lorenz_x = c(0.0, idx / n), lorenz_y = c(0.0, cumsum(xs) / sum(xs)))
}
