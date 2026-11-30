distance_correlation_result <- function(dcor, dcov2, dvarx, dvary, n) {
  structure(list(dcor = dcor, dcov2 = dcov2, dvarx = dvarx,
                 dvary = dvary, n = n), class = "distance_correlation_fit")
}

make_module_meta <- function() {
  structure(list(slug = "distance_correlation_r_d63", version = 1L), class = "r_mod_meta")
}
