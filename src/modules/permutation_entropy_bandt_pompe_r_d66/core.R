permutation_entropy <- function(x, order = 3L, delay = 1L) {
  x <- as.numeric(x)
  n <- length(x)
  m <- as.integer(order)
  tau <- as.integer(delay)
  if (length(m) != 1L || is.na(m) || m < 2L || m > 7L) {
    stop("embedding order must lie between two and seven")
  }
  if (length(tau) != 1L || is.na(tau) || tau < 1L) {
    stop("delay must be a positive integer")
  }
  if (any(!is.finite(x))) {
    stop("series must be finite")
  }
  windows <- n - (m - 1L) * tau
  if (windows < 1L) {
    stop("series is too short for the requested embedding")
  }
  n_patterns <- as.integer(factorial(m))
  counts <- integer(n_patterns)
  facts <- vapply(seq_len(m), function(k) factorial(m - k), numeric(1))
  for (i in seq_len(windows)) {
    idx <- i + (0L:(m - 1L)) * tau
    ord <- order(x[idx], seq_along(idx))
    remaining <- seq_len(m)
    code <- 0.0
    for (j in seq_len(m)) {
      a <- ord[j]
      code <- code + sum(remaining < a) * facts[j]
      remaining <- remaining[remaining != a]
    }
    counts[as.integer(code) + 1L] <- counts[as.integer(code) + 1L] + 1L
  }
  probs <- counts / windows
  positive <- probs[probs > 0]
  entropy <- -sum(positive * log(positive))
  entropy_norm <- entropy / log(n_patterns)
  permutation_entropy_result(entropy, entropy_norm, probs, counts, m, tau, windows)
}
