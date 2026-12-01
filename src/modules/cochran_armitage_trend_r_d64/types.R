cochran_armitage_result <- function(statistic, p_value, z_score) {
  structure(list(statistic = statistic, p_value = p_value, z_score = z_score),
            class = "cochran_armitage_fit")
}

make_module_meta <- function() {
  structure(list(slug = "cochran_armitage_trend_r_d64", version = 1L), class = "r_mod_meta")
}
