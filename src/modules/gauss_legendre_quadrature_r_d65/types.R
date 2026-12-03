gauss_legendre_result <- function(nodes, weights) {
  structure(list(nodes = as.numeric(nodes), weights = as.numeric(weights)),
            class = "gauss_legendre_rule")
}

make_module_meta <- function() {
  structure(list(slug = "gauss_legendre_quadrature_r_d65", version = 1L), class = "r_mod_meta")
}
