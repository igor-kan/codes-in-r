power_iter_result <- function(value, vector, iterations, residual, n) {
  structure(list(value = as.numeric(value), vector = as.numeric(vector),
                 iterations = as.integer(iterations), residual = as.numeric(residual),
                 n = as.integer(n)),
            class = "power_iter_fit")
}

make_module_meta <- function() {
  structure(list(slug = "power_iteration_eigen_r_d68", version = 1L), class = "r_mod_meta")
}
