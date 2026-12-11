turn_point_result <- function(turns, expected, variance, z_stat, p_value, n) {
  structure(list(turns = as.integer(turns), expected = as.numeric(expected),
                 variance = as.numeric(variance), z = as.numeric(z_stat),
                 p_value = as.numeric(p_value), n = as.integer(n)),
            class = "turn_point_fit")
}

make_module_meta <- function() {
  structure(list(slug = "turning_point_test_r_d69", version = 1L), class = "r_mod_meta")
}
