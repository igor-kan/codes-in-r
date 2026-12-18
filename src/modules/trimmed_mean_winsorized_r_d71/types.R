trimmed_result <- function(trimmed_mean, winsorized_mean, removed_each, n) {
  structure(list(trimmed_mean = as.numeric(trimmed_mean),
                 winsorized_mean = as.numeric(winsorized_mean),
                 removed_each = as.integer(removed_each),
                 n = as.integer(n)), class = "trimmed_fit")
}

make_module_meta <- function() {
  structure(list(slug = "trimmed_mean_winsorized_r_d71", version = 1L), class = "r_mod_meta")
}
