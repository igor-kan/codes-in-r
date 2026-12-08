adaptive_simpson_quad <- function(f, a, b, tol = 1e-8, max_depth = 50L) {
  a <- as.numeric(a)
  b <- as.numeric(b)
  if (!is.function(f)) {
    stop("f must be a function")
  }
  if (length(a) != 1L || length(b) != 1L || !is.finite(a) || !is.finite(b)) {
    stop("bounds must be finite scalars")
  }
  if (length(tol) != 1L || !is.finite(tol) || tol <= 0) {
    stop("tol must be a positive scalar")
  }
  if (length(max_depth) != 1L || is.na(max_depth) || max_depth < 1L) {
    stop("max_depth must be a positive integer")
  }
  if (a == b) {
    return(adaptive_quad_result(0.0, 0L, as.integer(max_depth), 0.0))
  }
  sign <- 1
  if (a > b) {
    tmp <- a
    a <- b
    b <- tmp
    sign <- -1
  }
  evals <- 0L
  counted <- function(t) {
    evals <<- evals + 1L
    as.numeric(f(t))[1L]
  }
  simpson <- function(x0, x2, f0, f1, f2) {
    (x2 - x0) / 6 * (f0 + 4 * f1 + f2)
  }
  fa <- counted(a)
  fb <- counted(b)
  mid <- (a + b) / 2
  fm <- counted(mid)
  whole <- simpson(a, b, fa, fm, fb)
  refine <- function(x0, x2, f0, f1, f2, s0, depth, eps) {
    xm <- (x0 + x2) / 2
    xl <- (x0 + xm) / 2
    xr <- (xm + x2) / 2
    fl <- counted(xl)
    fr <- counted(xr)
    left <- simpson(x0, xm, f0, fl, f1)
    right <- simpson(xm, x2, f1, fr, f2)
    if (depth <= 0L || abs(left + right - s0) <= 15 * eps) {
      return(left + right + (left + right - s0) / 15)
    }
    refine(x0, xm, f0, fl, f1, left, depth - 1L, eps / 2) +
      refine(xm, x2, f1, fr, f2, right, depth - 1L, eps / 2)
  }
  value <- refine(a, b, fa, fm, fb, whole, as.integer(max_depth), tol)
  adaptive_quad_result(sign * value, evals, as.integer(max_depth), abs(b - a))
}
