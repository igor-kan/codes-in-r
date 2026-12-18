gini_coefficient <- function(x) {
  x <- as.numeric(x)
  if (length(x) < 1L || any(!is.finite(x))) {
    stop("expected non-empty finite numeric vector")
  }
  if (any(x < 0)) {
    stop("gini coefficient requires nonnegative values")
  }
  n <- length(x)
  total <- sum(x)
  if (n == 1L || total <= 0) {
    return(gini_result(0, n, total))
  }
  xs <- sort(x)
  idx <- seq_len(n)
  num <- sum((2 * idx - n - 1) * xs)
  gini_result(num / (n * total), n, total)
}
