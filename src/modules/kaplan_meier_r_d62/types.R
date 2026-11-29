km_result <- function(time, surv, se, median_time) {
  structure(list(time = time, surv = surv, se = se, median_time = median_time),
            class = "km_fit")
}

make_module_meta <- function() {
  structure(list(slug = "kaplan_meier_r_d62", version = 1L), class = "r_mod_meta")
}
