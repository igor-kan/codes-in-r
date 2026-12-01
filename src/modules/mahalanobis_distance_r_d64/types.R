mahalanobis_distance_result <- function(distances, squared, center, cov) {
  structure(list(distances = distances, squared = squared,
                 center = center, cov = cov), class = "mahalanobis_fit")
}

make_module_meta <- function() {
  structure(list(slug = "mahalanobis_distance_r_d64", version = 1L), class = "r_mod_meta")
}
