check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    jaccard_similarity_r_d70_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
