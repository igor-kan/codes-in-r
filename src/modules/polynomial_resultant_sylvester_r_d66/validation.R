check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    polynomial_resultant_sylvester_r_d66_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
