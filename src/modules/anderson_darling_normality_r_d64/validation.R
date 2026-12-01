check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    anderson_darling_normality_r_d64_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
