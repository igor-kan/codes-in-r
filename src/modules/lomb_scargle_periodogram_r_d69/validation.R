check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    lomb_scargle_periodogram_r_d69_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
