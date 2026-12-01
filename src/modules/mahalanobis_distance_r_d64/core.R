mahalanobis_distances <- function(x, center = NULL, cov = NULL, tol = 1e-10) {
  x <- as.matrix(x)
  if (!is.numeric(x)) {
    stop("observations must be numeric")
  }
  n <- nrow(x)
  d <- ncol(x)
  if (n < 2L || d < 1L) {
    stop("need at least two rows and one column")
  }
  if (any(!is.finite(x))) {
    stop("observations must be finite")
  }
  if (is.null(center)) {
    center <- as.numeric(colMeans(x))
  }
  center <- as.numeric(center)
  if (length(center) != d) {
    stop("centre dimension mismatch")
  }
  if (is.null(cov)) {
    cov <- stats::cov(x)
  }
  cov <- as.matrix(cov)
  if (nrow(cov) != d || ncol(cov) != d) {
    stop("covariance dimension mismatch")
  }
  if (rcond(cov) < tol) {
    cov <- cov + diag(max(diag(cov), 1.0) * 1e-8, d)
  }
  inv <- solve(cov)
  diff <- sweep(x, 2L, center, "-")
  sq <- rowSums((diff %*% inv) * diff)
  sq <- pmax(sq, 0.0)
  mahalanobis_distance_result(as.numeric(sqrt(sq)), as.numeric(sq), center, cov)
}
