gershgorin_bounds <- function(A) {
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
  centers <- diag(A)
  radii <- numeric(n)
  for (i in seq_len(n)) {
    radii[i] <- sum(abs(A[i, -i]))
  }
  gershgorin_result(centers, radii, min(centers - radii),
                    max(centers + radii), n)
}
