check_numeric_vec <- function(x) {
  if (!is.numeric(x) || length(x) == 0L || any(!is.finite(x))) {
    hodges_lehmann_location_d73_stop("invalid", "expected non-empty finite numeric vector")
  }
  TRUE
}
