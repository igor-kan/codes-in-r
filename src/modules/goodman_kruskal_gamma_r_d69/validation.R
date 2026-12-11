check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    goodman_kruskal_gamma_r_d69_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
