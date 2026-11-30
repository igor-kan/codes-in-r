classical_mds_result <- function(values, points, stress, n, k) {
  structure(list(values = values, points = points, stress = stress,
                 n = n, k = k), class = "classical_mds_fit")
}

make_module_meta <- function() {
  structure(list(slug = "classical_mds_r_d63", version = 1L), class = "r_mod_meta")
}
