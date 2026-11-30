check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    distance_correlation_r_d63_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
