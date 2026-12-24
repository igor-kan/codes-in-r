ktau_res <- function(tau, conc, disc) {
  structure(list(tau = tau, conc = conc, disc = disc), class = "ktau_a")
}

make_module_meta <- function() {
  structure(list(slug = "kendall_tau_a_r_d1224", version = 1L), class = "r_mod_meta")
}
