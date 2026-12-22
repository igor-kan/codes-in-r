cohen_kappa <- function(rater_a, rater_b) {
  if (length(rater_a) < 1L || length(rater_a) != length(rater_b)) {
    stop("raters must have equal positive length")
  }
  if (any(is.na(rater_a)) || any(is.na(rater_b))) {
    stop("missing ratings are not allowed")
  }
  a <- as.character(rater_a)
  b <- as.character(rater_b)
  lvls <- sort(unique(c(a, b)))
  tab <- as.matrix(table(factor(a, levels = lvls),
                         factor(b, levels = lvls)))
  n <- sum(tab)
  po <- sum(diag(tab)) / n
  pa <- rowSums(tab) / n
  pb <- colSums(tab) / n
  pe <- sum(pa * pb)
  kappa <- if (1 - pe <= 1e-12) 1 else (po - pe) / (1 - pe)
  kappa_result(po, pe, kappa, n, length(lvls))
}
