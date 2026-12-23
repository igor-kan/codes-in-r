check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    cramer_von_mises_stat_d73_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
