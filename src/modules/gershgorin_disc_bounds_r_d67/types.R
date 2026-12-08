gershgorin_result <- function(centers, radii, lower, upper, n) {
  structure(list(centers = as.numeric(centers), radii = as.numeric(radii),
                 lower = as.numeric(lower), upper = as.numeric(upper),
                 n = as.integer(n)),
            class = "gershgorin_fit")
}

make_module_meta <- function() {
  structure(list(slug = "gershgorin_disc_bounds_r_d67", version = 1L), class = "r_mod_meta")
}
