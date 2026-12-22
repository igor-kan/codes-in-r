check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    rank_biserial_effect_r_d72_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
