check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    adjusted_rand_index_r_d70_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
