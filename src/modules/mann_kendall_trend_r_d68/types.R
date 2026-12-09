mann_kendall_result <- function(s_stat, tau, var_s, z_stat, p_value, n) {
  structure(list(s = as.numeric(s_stat), tau = as.numeric(tau),
                 var_s = as.numeric(var_s), z = as.numeric(z_stat),
                 p_value = as.numeric(p_value), n = as.integer(n)),
            class = "mann_kendall_fit")
}

make_module_meta <- function() {
  structure(list(slug = "mann_kendall_trend_r_d68", version = 1L), class = "r_mod_meta")
}
