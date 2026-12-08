adaptive_quad_result <- function(value, evals, max_depth, width) {
  structure(list(value = as.numeric(value), evals = as.integer(evals),
                 max_depth = as.integer(max_depth), width = as.numeric(width)),
            class = "adaptive_quad_fit")
}

make_module_meta <- function() {
  structure(list(slug = "adaptive_simpson_quad_r_d67", version = 1L), class = "r_mod_meta")
}
