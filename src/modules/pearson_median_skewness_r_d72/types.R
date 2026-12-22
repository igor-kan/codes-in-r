pms_result <- function(skewness, mean_value, median_value, sd_value, n) {
  structure(list(skewness = as.numeric(skewness),
                 mean_value = as.numeric(mean_value),
                 median_value = as.numeric(median_value),
                 sd_value = as.numeric(sd_value),
                 n = as.integer(n)), class = "pearson_median_fit")
}

make_module_meta <- function() {
  structure(list(slug = "pearson_median_skewness_r_d72", version = 1L), class = "r_mod_meta")
}
