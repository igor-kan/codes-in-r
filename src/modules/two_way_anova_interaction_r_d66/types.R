twoway_anova_result <- function(ss_a, ss_b, ss_ab, ss_e, df_a, df_b, df_ab, df_e,
                                ms_a, ms_b, ms_ab, ms_e, f_a, f_b, f_ab,
                                p_a, p_b, p_ab, n, reps) {
  structure(list(ss_a = as.numeric(ss_a), ss_b = as.numeric(ss_b),
                 ss_ab = as.numeric(ss_ab), ss_e = as.numeric(ss_e),
                 df_a = as.integer(df_a), df_b = as.integer(df_b),
                 df_ab = as.integer(df_ab), df_e = as.integer(df_e),
                 ms_a = as.numeric(ms_a), ms_b = as.numeric(ms_b),
                 ms_ab = as.numeric(ms_ab), ms_e = as.numeric(ms_e),
                 f_a = as.numeric(f_a), f_b = as.numeric(f_b), f_ab = as.numeric(f_ab),
                 p_a = as.numeric(p_a), p_b = as.numeric(p_b), p_ab = as.numeric(p_ab),
                 n = as.integer(n), reps = as.integer(reps)),
            class = "twoway_anova_fit")
}

make_module_meta <- function() {
  structure(list(slug = "two_way_anova_interaction_r_d66", version = 1L), class = "r_mod_meta")
}
