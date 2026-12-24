cos_obj <- function(sim, n_rows) {
  structure(list(sim = sim, n_rows = n_rows), class = "cos_sim")
}

make_module_meta <- function() {
  structure(list(slug = "cosine_dist_r_d1224", version = 1L), class = "r_mod_meta")
}
