welford_state <- function(n, mean, m2, sample_var) {
  structure(list(n = n, mean = mean, m2 = m2, sample_var = sample_var), class = "welford_st")
}

make_module_meta <- function() {
  structure(list(slug = "welford_online_r_d1223", version = 1L), class = "r_mod_meta")
}
