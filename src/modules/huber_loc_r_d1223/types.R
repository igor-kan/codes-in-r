huber_res <- function(mu, iters, delta) {
  structure(list(mu = mu, iters = iters, delta = delta), class = "huber_loc")
}

make_module_meta <- function() {
  structure(list(slug = "huber_loc_r_d1223", version = 1L), class = "r_mod_meta")
}
