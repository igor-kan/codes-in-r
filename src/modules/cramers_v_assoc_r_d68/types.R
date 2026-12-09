cramers_v_result <- function(v, chi_stat, df, p_value, n, k, r) {
  structure(list(v = as.numeric(v), chi_stat = as.numeric(chi_stat),
                 df = as.integer(df), p_value = as.numeric(p_value),
                 n = as.numeric(n), k = as.integer(k), r = as.integer(r)),
            class = "cramers_v_fit")
}

make_module_meta <- function() {
  structure(list(slug = "cramers_v_assoc_r_d68", version = 1L), class = "r_mod_meta")
}
