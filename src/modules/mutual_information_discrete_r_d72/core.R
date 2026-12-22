mutual_information_discrete <- function(x, y) {
  if (length(x) < 1L || length(x) != length(y)) {
    stop("vectors must have equal positive length")
  }
  if (any(is.na(x)) || any(is.na(y))) {
    stop("missing values are not allowed")
  }
  xs <- as.character(x)
  ys <- as.character(y)
  lx <- sort(unique(xs))
  ly <- sort(unique(ys))
  tab <- as.matrix(table(factor(xs, levels = lx),
                         factor(ys, levels = ly)))
  n <- sum(tab)
  pij <- tab / n
  pi <- rowSums(pij)
  pj <- colSums(pij)
  hx <- -sum(pi[pi > 0] * log(pi[pi > 0]))
  hy <- -sum(pj[pj > 0] * log(pj[pj > 0]))
  expected <- outer(pi, pj)
  mask <- pij > 0
  mi <- sum(pij[mask] * log(pij[mask] / expected[mask]))
  mi_result(mi, hx, hy, n)
}
