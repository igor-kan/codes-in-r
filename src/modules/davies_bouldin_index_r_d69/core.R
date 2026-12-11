davies_bouldin_index <- function(x, labels) {
  if (is.null(dim(x))) {
    x <- matrix(as.numeric(x), ncol = 1L)
  } else {
    x <- as.matrix(x)
  }
  if (!is.numeric(x)) {
    stop("data must be numeric")
  }
  if (any(!is.finite(x))) {
    stop("data must be finite")
  }
  n <- nrow(x)
  labels <- as.vector(labels)
  if (length(labels) != n) {
    stop("labels must match the number of rows")
  }
  lab <- as.integer(factor(labels))
  k <- length(unique(lab))
  if (k < 2L) {
    stop("need at least two clusters")
  }
  p <- ncol(x)
  centers <- matrix(0.0, k, p)
  scatter <- numeric(k)
  for (i in seq_len(k)) {
    pts <- x[lab == i, , drop = FALSE]
    ctr <- colMeans(pts)
    centers[i, ] <- ctr
    dev <- sweep(pts, 2L, ctr)
    scatter[i] <- mean(sqrt(rowSums(dev * dev)))
  }
  total <- 0.0
  for (i in seq_len(k)) {
    worst <- 0.0
    for (j in seq_len(k)) {
      if (j == i) next
      dij <- sqrt(sum((centers[i, ] - centers[j, ])^2))
      r <- if (dij > 0) {
        (scatter[i] + scatter[j]) / dij
      } else if (scatter[i] + scatter[j] <= 0) {
        0.0
      } else {
        Inf
      }
      if (r > worst) worst <- r
    }
    total <- total + worst
  }
  db_index_result(total / k, k, n, p)
}
