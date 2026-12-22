check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    cohen_kappa_agreement_r_d72_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
