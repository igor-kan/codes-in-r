yule_q_association <- function(tab) {
  if (is.matrix(tab)) {
    if (!is.numeric(tab) || nrow(tab) != 2L || ncol(tab) != 2L) {
      stop("expected a numeric 2x2 matrix")
    }
    a <- tab[1, 1]
    b <- tab[1, 2]
    c_v <- tab[2, 1]
    d <- tab[2, 2]
  } else if (is.numeric(tab) && length(tab) == 4L) {
    a <- tab[1]
    b <- tab[2]
    c_v <- tab[3]
    d <- tab[4]
  } else {
    stop("expected a 2x2 matrix or numeric vector of length four")
  }
  vals <- as.numeric(c(a, b, c_v, d))
  if (any(!is.finite(vals)) || any(vals < 0)) {
    stop("cell counts must be finite and nonnegative")
  }
  a <- vals[1]
  b <- vals[2]
  c_v <- vals[3]
  d <- vals[4]
  ad <- a * d
  bc <- b * c_v
  denom <- ad + bc
  q <- if (denom <= 0) 0 else (ad - bc) / denom
  yule_result(q, ad, bc, sum(vals))
}
