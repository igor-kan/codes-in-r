cvm_result <- function(statistic, n, mean_u) {
  structure(list(statistic = as.numeric(statistic), n = as.integer(n),
                 mean_u = as.numeric(mean_u)), class = "cvm_fit")
}

make_module_meta <- function() {
  structure(list(slug = "cramer_von_mises_stat_d73", version = 1L), class = "r_mod_meta")
}
