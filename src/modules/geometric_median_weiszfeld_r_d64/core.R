geometric_median_weiszfeld <- function(points, tol = 1e-10, maxit = 500L) {
  pts <- as.matrix(points)
  if (!is.numeric(pts)) {
    stop("points must be numeric")
  }
  if (nrow(pts) < 1L || ncol(pts) < 1L) {
    stop("points must have at least one row and column")
  }
  if (any(!is.finite(pts))) {
    stop("points must be finite")
  }
  n <- nrow(pts)
  x <- as.numeric(colMeans(pts))
  if (n == 1L) {
    return(geometric_median_result(x, 0L, TRUE))
  }
  converged <- FALSE
  it <- 0L
  for (k in seq_len(maxit)) {
    diff <- sweep(pts, 2L, x, "-")
    dist <- sqrt(rowSums(diff * diff))
    hit <- which(dist < 1e-14)
    if (length(hit) > 0L) {
      x <- as.numeric(pts[hit[1L], ])
      converged <- TRUE
      it <- k
      break
    }
    w <- 1.0 / dist
    xn <- as.numeric(colSums(pts * w) / sum(w))
    step <- sqrt(sum((xn - x)^2))
    x <- xn
    it <- k
    if (step <= tol * (1.0 + sqrt(sum(x^2)))) {
      converged <- TRUE
      break
    }
  }
  geometric_median_result(x, as.integer(it), converged)
}
