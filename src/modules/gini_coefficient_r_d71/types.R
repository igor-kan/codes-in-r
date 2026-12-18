gini_result <- function(gini, n, total) {
  structure(list(gini = as.numeric(gini), n = as.integer(n),
                 total = as.numeric(total)), class = "gini_fit")
}

make_module_meta <- function() {
  structure(list(slug = "gini_coefficient_r_d71", version = 1L), class = "r_mod_meta")
}
