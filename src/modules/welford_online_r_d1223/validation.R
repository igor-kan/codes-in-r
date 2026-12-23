check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    welford_online_r_d1223_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
