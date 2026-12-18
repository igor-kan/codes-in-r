theil_result <- function(theil, mean_value, n) {
  structure(list(theil = as.numeric(theil), mean_value = as.numeric(mean_value),
                 n = as.integer(n)), class = "theil_fit")
}

make_module_meta <- function() {
  structure(list(slug = "theil_index_r_d71", version = 1L), class = "r_mod_meta")
}
