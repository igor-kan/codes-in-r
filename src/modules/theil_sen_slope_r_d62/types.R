theil_sen_result <- function(slope, intercept, n_pairs) {
  structure(list(slope = slope, intercept = intercept, n_pairs = n_pairs),
            class = "theil_sen_fit")
}

make_module_meta <- function() {
  structure(list(slug = "theil_sen_slope_r_d62", version = 1L), class = "r_mod_meta")
}
