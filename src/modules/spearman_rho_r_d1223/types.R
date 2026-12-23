spear_res <- function(rho, n) {
  structure(list(rho = rho, n = n), class = "spearman_rho")
}

make_module_meta <- function() {
  structure(list(slug = "spearman_rho_r_d1223", version = 1L), class = "r_mod_meta")
}
