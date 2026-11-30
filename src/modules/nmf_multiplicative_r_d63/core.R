nmf_multiplicative <- function(v, rank, max_iter = 800L,
                              tol = 1e-9, eps = 1e-12) {
  v <- as.matrix(v)
  if (!is.numeric(v)) {
    stop("v must be numeric")
  }
  if (any(!is.finite(v)) || any(v < 0)) {
    stop("v must be finite and nonnegative")
  }
  m <- nrow(v)
  n <- ncol(v)
  rank <- as.integer(rank)
  if (rank < 1L || rank > min(m, n)) {
    stop("rank must be between one and min(nrow, ncol)")
  }
  w <- matrix(0.5 + 0.5 * sin(outer(seq_len(m), seq_len(rank), "*")), m, rank)
  h <- matrix(0.5 + 0.5 * cos(outer(seq_len(rank), seq_len(n), "+")), rank, n)
  w <- pmax(w, eps)
  h <- pmax(h, eps)
  vnorm <- norm(v, "F")
  if (!is.finite(vnorm) || vnorm == 0) {
    vnorm <- 1.0
  }
  errors <- numeric(0)
  it <- 0L
  for (step in seq_len(max_iter)) {
    it <- step
    h <- h * crossprod(w, v) / (crossprod(w) %*% h + eps)
    w <- w * tcrossprod(v, h) / (w %*% tcrossprod(h) + eps)
    w <- pmax(w, eps)
    h <- pmax(h, eps)
    err <- norm(v - w %*% h, "F") / vnorm
    errors <- c(errors, err)
    if (err <= tol) {
      break
    }
  }
  nmf_result(w, h, errors[length(errors)], errors, it)
}
