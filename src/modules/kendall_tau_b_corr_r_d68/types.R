kendall_tau_b_result <- function(tau, s_stat, z_stat, p_value, n, pairs) {
  structure(list(tau = as.numeric(tau), s = as.numeric(s_stat),
                 z = as.numeric(z_stat), p_value = as.numeric(p_value),
                 n = as.integer(n), pairs = as.numeric(pairs)),
            class = "kendall_tau_b_fit")
}

make_module_meta <- function() {
  structure(list(slug = "kendall_tau_b_corr_r_d68", version = 1L), class = "r_mod_meta")
}
