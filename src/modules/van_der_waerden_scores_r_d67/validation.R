check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    van_der_waerden_scores_r_d67_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
