vdw_result <- function(stat, df, p_value, scores, group_scores, group_sizes) {
  structure(list(stat = as.numeric(stat), df = as.integer(df),
                 p_value = as.numeric(p_value), scores = as.numeric(scores),
                 group_scores = as.numeric(group_scores),
                 group_sizes = as.numeric(group_sizes)),
            class = "vdw_fit")
}

make_module_meta <- function() {
  structure(list(slug = "van_der_waerden_scores_r_d67", version = 1L), class = "r_mod_meta")
}
