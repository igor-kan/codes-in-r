shapley_result <- function(values, n) {
  structure(list(values = as.numeric(values), n = as.integer(n)),
            class = "shapley_fit")
}

make_module_meta <- function() {
  structure(list(slug = "shapley_value_game_r_d65", version = 1L), class = "r_mod_meta")
}
