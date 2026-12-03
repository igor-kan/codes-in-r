check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    hp_filter_hodrick_prescott_r_d65_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
