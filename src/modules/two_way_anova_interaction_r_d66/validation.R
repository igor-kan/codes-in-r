check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    two_way_anova_interaction_r_d66_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
