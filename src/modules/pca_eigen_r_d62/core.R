pca_eigen <- function(x, center = TRUE, scale = FALSE) {
  x <- as.matrix(x)
  if (!is.numeric(x)) {
    stop("x must be numeric")
  }
  if (any(!is.finite(x))) {
    stop("x must be finite")
  }
  if (nrow(x) < 2L) {
    stop("need at least two rows")
  }
  if (scale) {
    sds <- apply(x, 2, stats::sd)
    if (any(sds == 0)) {
      stop("cannot scale zero-variance columns")
    }
    x <- sweep(x, 2, sds, "/")
  }
  if (center) {
    x <- sweep(x, 2, colMeans(x), "-")
  }
  covm <- crossprod(x) / (nrow(x) - 1L)
  eig <- eigen(covm, symmetric = TRUE)
  scores <- x %*% eig$vectors
  pca_result(eig$values, eig$vectors, scores, sum(diag(covm)))
}
