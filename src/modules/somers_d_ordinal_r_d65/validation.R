check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    somers_d_ordinal_r_d65_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
