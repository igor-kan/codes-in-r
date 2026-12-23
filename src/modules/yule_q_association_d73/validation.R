check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    yule_q_association_d73_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
