gkg_result <- function(gamma, concordant, discordant, valid_pairs, n) {
  structure(list(gamma = as.numeric(gamma), concordant = as.numeric(concordant),
                 discordant = as.numeric(discordant), valid_pairs = as.numeric(valid_pairs),
                 n = as.integer(n)),
            class = "gkg_fit")
}

make_module_meta <- function() {
  structure(list(slug = "goodman_kruskal_gamma_r_d69", version = 1L), class = "r_mod_meta")
}
