check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    power_iteration_eigen_r_d68_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
