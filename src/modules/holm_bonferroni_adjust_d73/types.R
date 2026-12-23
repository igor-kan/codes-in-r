holm_result <- function(adjusted, raw, n) {
  structure(list(adjusted = as.numeric(adjusted), raw = as.numeric(raw),
                 n = as.integer(n)), class = "holm_fit")
}

make_module_meta <- function() {
  structure(list(slug = "holm_bonferroni_adjust_d73", version = 1L), class = "r_mod_meta")
}
