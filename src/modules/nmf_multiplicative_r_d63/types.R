nmf_result <- function(W, H, error, errors, iterations) {
  structure(list(W = W, H = H, error = error, errors = errors,
                 iterations = iterations), class = "nmf_multiplicative_fit")
}

make_module_meta <- function() {
  structure(list(slug = "nmf_multiplicative_r_d63", version = 1L), class = "r_mod_meta")
}
