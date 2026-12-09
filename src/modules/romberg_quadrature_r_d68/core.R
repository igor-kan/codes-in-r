romberg_integrate <- function(f, a, b, levels = 6L, tol = 1e-10) {
  if (!is.function(f)) {
    stop("f must be a function")
  }
  a <- as.numeric(a)
  b <- as.numeric(b)
  if (length(a) != 1L || length(b) != 1L || !is.finite(a) || !is.finite(b)) {
    stop("bounds must be finite scalars")
  }
  if (length(levels) != 1L || is.na(levels) || levels < 1L) {
    stop("levels must be a positive integer")
  }
  if (length(tol) != 1L || !is.finite(tol) || tol <= 0) {
    stop("tol must be a positive scalar")
  }
  L <- as.integer(levels)
  if (a == b) {
    return(romberg_result(0.0, 1L, 0L, a, b))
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
  R <- matrix(0.0, L, L)
  R[1, 1] <- 0.5 * (b - a) * (counted(a) + counted(b))
  last <- 1L
  if (L >= 2L) {
    h <- b - a
    for (i in 2:L) {
      h <- h / 2
      s <- 0.0
      k <- 1L
      npts <- 2^(i - 2)
      while (k <= npts) {
        s <- s + counted(a + (2 * k - 1) * h)
        k <- k + 1L
      }
      R[i, 1] <- 0.5 * R[i - 1, 1] + h * s
      for (j in 2:i) {
        R[i, j] <- R[i, j - 1] + (R[i, j - 1] - R[i - 1, j - 1]) / (4^(j - 1) - 1)
      }
      last <- i
      if (abs(R[i, i] - R[i - 1, i - 1]) < tol) break
    }
  }
  romberg_result(sign * R[last, last], last, evals, a, b)
}
