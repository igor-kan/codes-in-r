theil_index <- function(x) {
  x <- as.numeric(x)
  if (length(x) < 1L || any(!is.finite(x))) {
    stop("expected non-empty finite numeric vector")
  }
  if (any(x < 0)) {
    stop("theil index requires nonnegative values")
  }
  n <- length(x)
  total <- sum(x)
  if (total <= 0) {
    return(theil_result(0, 0, n))
  }
  m <- total / n
  ratios <- x / m
  terms <- ifelse(ratios > 0, ratios * log(ratios), 0)
  theil_result(mean(terms), m, n)
}
