conjugate_gradient_solver <- function(A, b, tol = 1e-10, maxit = NULL) {
  A <- as.matrix(A)
  b <- as.numeric(b)
  if (!is.numeric(A)) {
    stop("matrix must be numeric")
  }
  if (nrow(A) != ncol(A)) {
    stop("matrix must be square")
  }
  n <- nrow(A)
  if (length(b) != n) {
    stop("b must match the matrix dimension")
  }
  if (any(!is.finite(A)) || any(!is.finite(b))) {
    stop("inputs must be finite")
  }
  if (length(tol) != 1L || !is.finite(tol) || tol <= 0) {
    stop("tol must be a positive scalar")
  }
  if (is.null(maxit)) maxit <- max(10L, 5L * n)
  if (length(maxit) != 1L || is.na(maxit) || maxit < 1L) {
    stop("maxit must be a positive integer")
  }
  x <- numeric(n)
  bnorm <- sqrt(sum(b * b))
  if (bnorm == 0) {
    return(cg_result(x, 0L, 0.0, n))
  }
  r <- b
  p <- r
  rs <- sum(r * r)
  iter <- 0L
  for (k in seq_len(as.integer(maxit))) {
    Ap <- as.numeric(A %*% p)
    denom <- sum(p * Ap)
    if (!is.finite(denom) || abs(denom) < 1e-300) break
    alpha <- rs / denom
    x <- x + alpha * p
    r <- r - alpha * Ap
    rs_new <- sum(r * r)
    iter <- k
    if (sqrt(rs_new) <= tol * bnorm) {
      rs <- rs_new
      break
    }
    beta <- rs_new / rs
    p <- r + beta * p
    rs <- rs_new
  }
  cg_result(x, iter, sqrt(sum(r * r)), n)
}
