runs_test_result <- function(runs, n1, n2, expected, var, z_stat, p_value) {
  structure(list(runs = as.integer(runs), n1 = as.integer(n1), n2 = as.integer(n2),
                 expected = as.numeric(expected), var = as.numeric(var),
                 z = as.numeric(z_stat), p_value = as.numeric(p_value)),
            class = "runs_test_fit")
}

make_module_meta <- function() {
  structure(list(slug = "runs_test_randomness_r_d68", version = 1L), class = "r_mod_meta")
}
