pca_obj <- function(sdev, prop_var, loadings) {
  structure(list(sdev = sdev, prop_var = prop_var, loadings = loadings), class = "pca_cov")
}

make_module_meta <- function() {
  structure(list(slug = "pca_cov_r_d1223", version = 1L), class = "r_mod_meta")
}
