check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    wilcoxon_signed_rank_r_d71_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
