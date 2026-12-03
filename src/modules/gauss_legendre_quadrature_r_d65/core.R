gauss_legendre <- function(n) {
  n <- as.integer(n)
  if (length(n) != 1L || is.na(n) || n < 1L || n > 60L) {
    stop("order must lie between one and sixty")
  }
  nodes <- numeric(n)
  weights <- numeric(n)
  for (i in seq_len(n)) {
    z <- cos(pi * (i - 0.25) / (n + 0.5))
    dp <- 1.0
    for (iter in seq_len(100L)) {
      p1 <- 1.0
      p2 <- 0.0
      for (j in seq_len(n)) {
        p3 <- p2
        p2 <- p1
        p1 <- ((2.0 * j - 1.0) * z * p2 - (j - 1.0) * p3) / j
      }
      dp <- n * (z * p1 - p2) / (z * z - 1.0)
      dz <- p1 / dp
      z <- z - dz
      if (abs(dz) < 1e-15) {
        break
      }
    }
    nodes[i] <- z
    weights[i] <- 2.0 / ((1.0 - z * z) * dp * dp)
  }
  ord <- order(nodes)
  gauss_legendre_result(nodes[ord], weights[ord])
}

gauss_legendre_integrate <- function(rule, fn, a = -1, b = 1) {
  if (!is.function(fn)) {
    stop("fn must be a function")
  }
  if (!is.finite(a) || !is.finite(b) || b <= a) {
    stop("integration interval must be finite with b greater than a")
  }
  mid <- 0.5 * (a + b)
  half <- 0.5 * (b - a)
  half * sum(rule$weights * fn(mid + half * rule$nodes))
}
