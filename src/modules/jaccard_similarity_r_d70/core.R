set_similarity <- function(a, b) {
  a <- as.numeric(a)
  b <- as.numeric(b)
  if (any(!is.finite(a)) || any(!is.finite(b))) {
    stop("set members must be finite")
  }
  sa <- unique(a)
  sb <- unique(b)
  inter <- length(intersect(sa, sb))
  uni <- length(union(sa, sb))
  na <- length(sa)
  nb <- length(sb)
  jac <- if (uni == 0L) 1.0 else inter / uni
  dice <- if ((na + nb) == 0L) 1.0 else (2 * inter) / (na + nb)
  set_similarity_result(jac, dice, inter, uni, na, nb)
}
