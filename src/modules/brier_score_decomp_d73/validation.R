check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    brier_score_decomp_d73_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
