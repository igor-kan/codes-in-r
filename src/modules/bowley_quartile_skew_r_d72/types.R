bowley_result <- function(q1, q2, q3, bowley, n) {
  structure(list(q1 = as.numeric(q1), q2 = as.numeric(q2),
                 q3 = as.numeric(q3), bowley = as.numeric(bowley),
                 n = as.integer(n)), class = "bowley_fit")
}

make_module_meta <- function() {
  structure(list(slug = "bowley_quartile_skew_r_d72", version = 1L), class = "r_mod_meta")
}
