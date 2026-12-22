ghm_result <- function(geometric, harmonic, arithmetic, n) {
  structure(list(geometric = as.numeric(geometric),
                 harmonic = as.numeric(harmonic),
                 arithmetic = as.numeric(arithmetic),
                 n = as.integer(n)), class = "geom_harm_fit")
}

make_module_meta <- function() {
  structure(list(slug = "geometric_harmonic_mean_r_d72", version = 1L), class = "r_mod_meta")
}
