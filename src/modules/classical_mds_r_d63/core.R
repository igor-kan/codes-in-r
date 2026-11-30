classical_mds <- function(d, k = 2L, eps = 1e-10) {
  d <- as.matrix(d)
  if (!is.numeric(d)) {
    stop("distance matrix must be numeric")
  }
  if (nrow(d) != ncol(d)) {
    stop("distance matrix must be square")
  }
  n <- nrow(d)
  if (n < 1L) {
    stop("empty distance matrix")
  }
  if (any(!is.finite(d))) {
    stop("distance matrix must be finite")
  }
  k <- as.integer(k)
  if (k < 0L) {
    stop("target dimension must be non-negative")
  }
  d2 <- d^2
  j <- diag(n) - matrix(1.0 / n, n, n)
  b <- -0.5 * j %*% d2 %*% j
  eig <- eigen(b, symmetric = TRUE)
  vals <- eig$values
  pos <- which(vals > eps)
  kk <- min(k, length(pos))
  if (kk < 1L) {
    points <- matrix(0.0, n, 0L)
  } else {
    idx <- pos[seq_len(kk)]
    points <- sweep(eig$vectors[, idx, drop = FALSE], 2, sqrt(vals[idx]), "*")
  }
  if (ncol(points) >= 1L) {
    rec <- as.matrix(stats::dist(points))
    denom <- sum(d^2)
    stress <- if (denom > 0) sqrt(sum((rec - d)^2) / denom) else 0.0
  } else {
    stress <- if (sum(d^2) > 0) 1.0 else 0.0
  }
  classical_mds_result(vals, points, stress, n, kk)
}
