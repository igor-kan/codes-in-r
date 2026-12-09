runs_test_randomness <- function(sequence) {
  x <- as.numeric(sequence)
  n <- length(x)
  if (n < 2L) {
    stop("need at least two observations")
  }
  if (any(!is.finite(x))) {
    stop("observations must be finite")
  }
  if (any(x != 0 & x != 1)) {
    stop("sequence must be binary zero or one")
  }
  n1 <- sum(x == 1)
  n2 <- n - n1
  if (n1 == 0L || n2 == 0L) {
    stop("both symbols must occur")
  }
  runs <- 1L + sum(x[-1L] != x[-n])
  expected <- 1 + (2 * n1 * n2) / n
  var <- (2 * n1 * n2 * (2 * n1 * n2 - n)) / (n^2 * (n - 1))
  z <- if (var > 0) (runs - expected) / sqrt(var) else 0.0
  runs_test_result(runs, n1, n2, expected, var, z, 2 * pnorm(-abs(z)))
}
