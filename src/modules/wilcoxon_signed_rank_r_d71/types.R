signed_rank_result <- function(w_plus, w_minus, statistic, n, zeros) {
  structure(list(w_plus = as.numeric(w_plus), w_minus = as.numeric(w_minus),
                 statistic = as.numeric(statistic), n = as.integer(n),
                 zeros = as.integer(zeros)), class = "signed_rank_fit")
}

make_module_meta <- function() {
  structure(list(slug = "wilcoxon_signed_rank_r_d71", version = 1L), class = "r_mod_meta")
}
