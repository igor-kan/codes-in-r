sor_result <- function(x, iterations, residual, converged, n) {
  structure(list(x = as.numeric(x), iterations = as.integer(iterations),
                 residual = as.numeric(residual), converged = isTRUE(converged),
                 n = as.integer(n)),
            class = "sor_fit")
}

make_module_meta <- function() {
  structure(list(slug = "gauss_seidel_sor_r_d67", version = 1L), class = "r_mod_meta")
}
