newton_dd_result <- function(coef, values, n) {
  structure(list(coef = as.numeric(coef), values = as.numeric(values),
                 n = as.integer(n)),
            class = "newton_dd_fit")
}

make_module_meta <- function() {
  structure(list(slug = "newton_divided_difference_r_d67", version = 1L), class = "r_mod_meta")
}
