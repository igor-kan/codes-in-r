check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    silhouette_cluster_quality_r_d66_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
