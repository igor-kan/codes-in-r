cohens_d_result <- function(d, magnitude, n1, n2) {
  structure(list(d = as.numeric(d), magnitude = magnitude,
                 n1 = as.integer(n1), n2 = as.integer(n2)),
            class = "cohens_d_fit")
}

make_module_meta <- function() {
  structure(list(slug = "cohens_d_effect_r_d70", version = 1L), class = "r_mod_meta")
}
