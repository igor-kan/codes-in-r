newton_system <- function(fn, x0, tol = 1e-10, maxit = 100L, h = 1e-6) {
  x <- as.numeric(x0)
  if (length(x) != 2L) {
    stop("initial guess must have two components")
  }
  if (!is.function(fn)) {
    stop("fn must be a function")
  }
  f <- as.numeric(fn(x))
  if (length(f) != 2L) {
    stop("fn must return two residuals")
  }
  for (k in seq_len(maxit)) {
    jac <- matrix(0.0, 2, 2)
    for (j in seq_len(2L)) {
      step <- numeric(2L)
      step[j] <- h
      plus <- as.numeric(fn(x + step))
      minus <- as.numeric(fn(x - step))
      jac[, j] <- (plus - minus) / (2.0 * h)
    }
    delta <- tryCatch(solve(jac, -f), error = function(e) NULL)
    if (is.null(delta)) {
      stop("singular Jacobian encountered")
    }
    x <- x + as.numeric(delta)
    f <- as.numeric(fn(x))
    if (max(abs(f)) <= tol) {
      return(newton_system_result(x, max(abs(f)), as.integer(k), TRUE))
    }
  }
  newton_system_result(x, max(abs(f)), as.integer(maxit), FALSE)
}
