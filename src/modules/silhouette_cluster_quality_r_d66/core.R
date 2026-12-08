silhouette_coefficients <- function(dist_mat, cluster) {
  D <- as.matrix(dist_mat)
  if (nrow(D) != ncol(D)) {
    stop("distance matrix must be square")
  }
  n <- nrow(D)
  if (length(cluster) != n) {
    stop("cluster assignment must match the distance matrix order")
  }
  if (n < 2L) {
    stop("need at least two observations")
  }
  if (any(!is.finite(D))) {
    stop("distances must be finite")
  }
  if (any(D < -1e-10)) {
    stop("distances must be non-negative")
  }
  if (max(abs(D - t(D))) > 1e-8) {
    stop("distance matrix must be symmetric")
  }
  if (any(abs(diag(D)) > 1e-8)) {
    stop("distance matrix must have a zero diagonal")
  }
  labels <- unique(cluster)
  if (length(labels) < 1L) {
    stop("cluster assignment must be non-empty")
  }
  scores <- numeric(n)
  for (i in seq_len(n)) {
    own <- which(cluster == cluster[i])
    own <- own[own != i]
    if (length(own) == 0L) {
      scores[i] <- 0.0
      next
    }
    a_i <- mean(D[i, own])
    other <- setdiff(labels, cluster[i])
    if (length(other) == 0L) {
      scores[i] <- 0.0
      next
    }
    b_i <- Inf
    for (lab in other) {
      idx <- which(cluster == lab)
      b_i <- min(b_i, mean(D[i, idx]))
    }
    denom <- max(a_i, b_i)
    scores[i] <- if (denom > 0) (b_i - a_i) / denom else 0.0
  }
  silhouette_result(scores, mean(scores), cluster)
}
