romberg_result <- function(value, levels, evals, a, b) {
  structure(list(value = as.numeric(value), levels = as.integer(levels),
                 evals = as.integer(evals), a = as.numeric(a), b = as.numeric(b)),
            class = "romberg_fit")
}

make_module_meta <- function() {
  structure(list(slug = "romberg_quadrature_r_d68", version = 1L), class = "r_mod_meta")
}
