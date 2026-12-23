gini_obj <- function(gini, lorenz_x, lorenz_y) {
  structure(list(gini = gini, lorenz_x = lorenz_x, lorenz_y = lorenz_y), class = "gini_lorenz")
}

make_module_meta <- function() {
  structure(list(slug = "gini_lorenz_r_d1223", version = 1L), class = "r_mod_meta")
}
