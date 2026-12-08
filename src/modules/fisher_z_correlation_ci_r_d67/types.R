fisher_z_result <- function(r, z, se, lower, upper, z_stat, p_value, n) {
  structure(list(r = as.numeric(r), z = as.numeric(z), se = as.numeric(se),
                 lower = as.numeric(lower), upper = as.numeric(upper),
                 z_stat = as.numeric(z_stat), p_value = as.numeric(p_value),
                 n = as.integer(n)),
            class = "fisher_z_fit")
}

make_module_meta <- function() {
  structure(list(slug = "fisher_z_correlation_ci_r_d67", version = 1L), class = "r_mod_meta")
}
