lloyd_kmeans <- function(x, k, max_iter = 100L, tol = 1e-8) {
  x <- as.matrix(x)
  if (!is.numeric(x)) {
    stop("x must be numeric")
  }
  if (any(!is.finite(x))) {
    stop("x must be finite")
  }
  n <- nrow(x)
  if (k < 1L || k > n) {
    stop("k must be between 1 and n")
  }
  idx <- unique(round(seq(1, n, length.out = k)))
  if (length(idx) < k) {
    stop("could not find k distinct initial centers")
  }
  centers <- x[idx, , drop = FALSE]
  labels <- integer(n)
  inertia <- numeric(0)
  iter <- 0L
  for (step in seq_len(max_iter)) {
    iter <- step
    d2 <- outer(rowSums(x^2), rep(1.0, k)) +
      outer(rep(1.0, n), rowSums(centers^2)) -
      2.0 * x %*% t(centers)
    labels <- max.col(-d2, ties.method = "first")
    new_centers <- centers
    for (j in seq_len(k)) {
      members <- which(labels == j)
      if (length(members) > 0L) {
        new_centers[j, ] <- colMeans(x[members, , drop = FALSE])
      }
    }
    shift <- sum((new_centers - centers)^2)
    centers <- new_centers
    resid <- x - centers[labels, , drop = FALSE]
    inertia <- c(inertia, sum(resid^2))
    if (shift < tol) {
      break
    }
  }
  lloyd_result(centers, as.integer(labels), inertia, iter)
}
