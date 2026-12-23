welch_res <- function(t_stat, df, p_val) {
  structure(list(t_stat = t_stat, df = df, p_val = p_val), class = "welch_t")
}

make_module_meta <- function() {
  structure(list(slug = "welch_ttest_r_d1223", version = 1L), class = "r_mod_meta")
}
