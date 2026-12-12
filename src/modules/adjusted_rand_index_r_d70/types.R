ari_result <- function(ari, rand, n) {
  structure(list(ari = as.numeric(ari), rand = as.numeric(rand),
                 n = as.integer(n)), class = "ari_fit")
}

make_module_meta <- function() {
  structure(list(slug = "adjusted_rand_index_r_d70", version = 1L), class = "r_mod_meta")
}
