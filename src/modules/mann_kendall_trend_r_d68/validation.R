check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    mann_kendall_trend_r_d68_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
