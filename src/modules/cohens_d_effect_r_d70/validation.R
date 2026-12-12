check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    cohens_d_effect_r_d70_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
