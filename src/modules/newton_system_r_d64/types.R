newton_system_result <- function(root, residual, iterations, converged) {
  structure(list(root = root, residual = residual, iterations = iterations,
                 converged = converged), class = "newton_system_fit")
}

make_module_meta <- function() {
  structure(list(slug = "newton_system_r_d64", version = 1L), class = "r_mod_meta")
}
