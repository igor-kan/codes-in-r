ad_normality_result <- function(statistic, adjusted) {
  structure(list(statistic = statistic, adjusted = adjusted),
            class = "ad_normality_fit")
}

make_module_meta <- function() {
  structure(list(slug = "anderson_darling_normality_r_d64", version = 1L), class = "r_mod_meta")
}
