resultant_result <- function(value, degree_p, degree_q) {
  structure(list(value = as.numeric(value), degree_p = as.integer(degree_p),
                 degree_q = as.integer(degree_q)),
            class = "resultant_fit")
}

make_module_meta <- function() {
  structure(list(slug = "polynomial_resultant_sylvester_r_d66", version = 1L), class = "r_mod_meta")
}
