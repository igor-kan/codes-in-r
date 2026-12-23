brier_result <- function(brier, reliability, resolution, uncertainty, n) {
  structure(list(brier = as.numeric(brier),
                 reliability = as.numeric(reliability),
                 resolution = as.numeric(resolution),
                 uncertainty = as.numeric(uncertainty),
                 n = as.integer(n)), class = "brier_fit")
}

make_module_meta <- function() {
  structure(list(slug = "brier_score_decomp_d73", version = 1L), class = "r_mod_meta")
}
