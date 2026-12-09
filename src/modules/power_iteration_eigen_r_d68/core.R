power_iteration <- function(A, maxit = 500L, tol = 1e-10) {
  A <- as.matrix(A)
  if (!is.numeric(A)) {
    stop("matrix must be numeric")
  }
  if (nrow(A) != ncol(A)) {
    stop("matrix must be square")
  }
  n <- nrow(A)
  if (n < 1L) {
    stop("matrix must be non-empty")
  }
  if (any(!is.finite(A))) {
    stop("entries must be finite")
  }
  if (length(maxit) != 1L || is.na(maxit) || maxit < 1L) {
    stop("maxit must be a positive integer")
  }
  if (length(tol) != 1L || !is.finite(tol) || tol <= 0) {
    stop("tol must be a positive scalar")
  }
  v <- rep(1 / sqrt(n), n)
  value <- 0.0
  residual <- Inf
  iter <- 0L
  for (i in seq_len(as.integer(maxit))) {
    w <- as.numeric(A %*% v)
    norm_w <- sqrt(sum(w * w))
    if (norm_w <= 0) {
      stop("zero vector encountered")
    }
    v_new <- w / norm_w
    value <- sum(v_new * w)
    residual <- sqrt(sum((as.numeric(A %*% v_new) - value * v_new)^2))
    iter <- i
    v <- v_new
    if (residual < tol) break
  }
  power_iter_result(value, v, iter, residual, n)
}
