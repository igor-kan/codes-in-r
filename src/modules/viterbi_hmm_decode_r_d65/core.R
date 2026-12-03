viterbi_decode <- function(log_pi, log_A, log_B) {
  log_pi <- as.numeric(log_pi)
  log_A <- as.matrix(log_A)
  log_B <- as.matrix(log_B)
  k <- length(log_pi)
  if (k < 1L) {
    stop("state prior must be non-empty")
  }
  if (nrow(log_A) != k || ncol(log_A) != k) {
    stop("transition matrix must be k by k")
  }
  tn <- nrow(log_B)
  if (tn < 1L || ncol(log_B) != k) {
    stop("emission matrix must have t rows and k columns")
  }
  if (any(!is.finite(log_pi)) || any(!is.finite(log_A)) || any(!is.finite(log_B))) {
    stop("log-probabilities must be finite")
  }
  delta <- matrix(-Inf, tn, k)
  psi <- matrix(0L, tn, k)
  delta[1L, ] <- log_pi + log_B[1L, ]
  if (tn >= 2L) {
    for (t in 2:tn) {
      prev <- delta[t - 1L, ]
      for (state in seq_len(k)) {
        scores <- prev + log_A[, state]
        best <- which.max(scores)
        psi[t, state] <- best
        delta[t, state] <- scores[best] + log_B[t, state]
      }
    }
  }
  last <- which.max(delta[tn, ])
  path <- integer(tn)
  path[tn] <- last
  if (tn >= 2L) {
    for (t in (tn - 1L):1L) {
      path[t] <- psi[t + 1L, path[t + 1L]]
    }
  }
  viterbi_result(path, delta[tn, last])
}
