box_m_result <- function(stat, chi_stat, df, p_value, df_total, p, k) {
  structure(list(stat = as.numeric(stat), chi_stat = as.numeric(chi_stat),
                 df = as.integer(df), p_value = as.numeric(p_value),
                 df_total = as.numeric(df_total), p = as.integer(p),
                 k = as.integer(k)),
            class = "box_m_fit")
}

make_module_meta <- function() {
  structure(list(slug = "box_m_covariance_test_r_d67", version = 1L), class = "r_mod_meta")
}
