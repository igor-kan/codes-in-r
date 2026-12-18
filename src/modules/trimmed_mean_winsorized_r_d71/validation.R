check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    trimmed_mean_winsorized_r_d71_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
