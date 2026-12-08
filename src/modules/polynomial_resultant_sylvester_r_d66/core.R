polynomial_resultant <- function(p, q) {
  p <- as.numeric(p)
  q <- as.numeric(q)
  if (length(p) == 0L || length(q) == 0L) {
    stop("polynomials must be non-empty coefficient vectors")
  }
  if (any(!is.finite(p)) || any(!is.finite(q))) {
    stop("coefficients must be finite")
  }
  if (all(p == 0) || all(q == 0)) {
    stop("the zero polynomial has no resultant")
  }
  trim <- function(coefs) {
    k <- 1L
    while (k < length(coefs) && coefs[k] == 0) {
      k <- k + 1L
    }
    coefs[k:length(coefs)]
  }
  p <- trim(p)
  q <- trim(q)
  m <- length(p) - 1L
  n <- length(q) - 1L
  if (m == 0L) {
    return(resultant_result(p[1]^n, m, n))
  }
  if (n == 0L) {
    return(resultant_result(q[1]^m, m, n))
  }
  size <- m + n
  S <- matrix(0.0, size, size)
  for (i in seq_len(n)) {
    S[i, i:(i + m)] <- p
  }
  for (j in seq_len(m)) {
    S[n + j, j:(j + n)] <- q
  }
  resultant_result(det(S), m, n)
}
