chow_result <- function(f_stat, df1, df2, ssr_pooled, ssr_segments, p_value) {
  structure(list(f_stat = as.numeric(f_stat), df1 = as.integer(df1),
                 df2 = as.integer(df2), ssr_pooled = as.numeric(ssr_pooled),
                 ssr_segments = as.numeric(ssr_segments), p_value = as.numeric(p_value)),
            class = "chow_fit")
}

make_module_meta <- function() {
  structure(list(slug = "chow_structural_break_test_r_d66", version = 1L), class = "r_mod_meta")
}
