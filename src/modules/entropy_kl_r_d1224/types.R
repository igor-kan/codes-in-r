info_res <- function(entropy_p, kl_pq) {
  structure(list(entropy_p = entropy_p, kl_pq = kl_pq), class = "info_kl")
}

make_module_meta <- function() {
  structure(list(slug = "entropy_kl_r_d1224", version = 1L), class = "r_mod_meta")
}
