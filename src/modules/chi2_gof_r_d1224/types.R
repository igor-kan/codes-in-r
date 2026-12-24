chi2_res <- function(stat, df, p_val) {
  structure(list(stat = stat, df = df, p_val = p_val), class = "chi2_gof")
}

make_module_meta <- function() {
  structure(list(slug = "chi2_gof_r_d1224", version = 1L), class = "r_mod_meta")
}
