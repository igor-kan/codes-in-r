check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    cramers_v_assoc_r_d68_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
