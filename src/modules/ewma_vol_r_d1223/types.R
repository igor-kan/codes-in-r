ewma_res <- function(variance, vol, lambda) {
  structure(list(variance = variance, vol = vol, lambda = lambda), class = "ewma_vol")
}

make_module_meta <- function() {
  structure(list(slug = "ewma_vol_r_d1223", version = 1L), class = "r_mod_meta")
}
