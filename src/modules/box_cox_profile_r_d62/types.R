box_cox_result <- function(lambda, loglik, n) {
  structure(list(lambda = lambda, loglik = loglik, n = n), class = "box_cox_fit")
}

make_module_meta <- function() {
  structure(list(slug = "box_cox_profile_r_d62", version = 1L), class = "r_mod_meta")
}
