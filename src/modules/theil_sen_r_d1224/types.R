ts_fit <- function(slope, intercept) {
  structure(list(slope = slope, intercept = intercept), class = "theil_sen")
}

make_module_meta <- function() {
  structure(list(slug = "theil_sen_r_d1224", version = 1L), class = "r_mod_meta")
}
