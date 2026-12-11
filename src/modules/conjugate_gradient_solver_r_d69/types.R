cg_result <- function(x, iterations, residual, n) {
  structure(list(x = as.numeric(x), iterations = as.integer(iterations),
                 residual = as.numeric(residual), n = as.integer(n)),
            class = "cg_fit")
}

make_module_meta <- function() {
  structure(list(slug = "conjugate_gradient_solver_r_d69", version = 1L), class = "r_mod_meta")
}
