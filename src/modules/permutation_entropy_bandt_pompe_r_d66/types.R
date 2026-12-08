permutation_entropy_result <- function(entropy, entropy_norm, probabilities, counts,
                                        order, delay, windows) {
  structure(list(entropy = as.numeric(entropy), entropy_norm = as.numeric(entropy_norm),
                 probabilities = as.numeric(probabilities),
                 counts = as.integer(counts), order = as.integer(order),
                 delay = as.integer(delay), windows = as.integer(windows)),
            class = "permutation_entropy_fit")
}

make_module_meta <- function() {
  structure(list(slug = "permutation_entropy_bandt_pompe_r_d66", version = 1L), class = "r_mod_meta")
}
