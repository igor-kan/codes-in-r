gauss_seidel_sor <- function(A, b, omega = 1.0, tol = 1e-10, maxit = 1000L) {
  A <- as.matrix(A)
  b <- as.numeric(b)
  n <- nrow(A)
  if (n != ncol(A)) {
    stop("A must be square")
  }
  if (length(b) != n) {
    stop("b must match the system dimension")
  }
  if (any(!is.finite(A)) || any(!is.finite(b))) {
    stop("system entries must be finite")
  }
  if (any(diag(A) == 0)) {
    stop("diagonal entries must be non-zero")
  }
  if (length(omega) != 1L || !is.finite(omega) || omega <= 0 || omega >= 2) {
    stop("relaxation omega must lie strictly between zero and two")
  }
  if (length(tol) != 1L || !is.finite(tol) || tol <= 0) {
    stop("tol must be a positive scalar")
  }
  if (length(maxit) != 1L || is.na(maxit) || maxit < 1L) {
    stop("maxit must be a positive integer")
  }
  x <- numeric(n)
  converged <- FALSE
  iteration <- 0L
  for (iter in seq_len(as.integer(maxit))) {
    x_old <- x
    for (i in seq_len(n)) {
      partial <- sum(A[i, -i] * x[-i])
      x[i] <- (1 - omega) * x[i] + omega * (b[i] - partial) / A[i, i]
    }
    iteration <- iter
    if (max(abs(x - x_old)) < tol) {
      converged <- TRUE
      break
    }
  }
  residual <- max(abs(as.numeric(A %*% x) - b))
  sor_result(x, iteration, residual, converged, n)
}
