hp_filter_result <- function(trend, cycle, lambda) {
  structure(list(trend = trend, cycle = cycle, lambda = lambda),
            class = "hp_filter_fit")
}

make_module_meta <- function() {
  structure(list(slug = "hp_filter_hodrick_prescott_r_d65", version = 1L), class = "r_mod_meta")
}
