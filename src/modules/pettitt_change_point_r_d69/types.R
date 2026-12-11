pettitt_result <- function(stat, change_point, p_value, n) {
  structure(list(stat = as.numeric(stat), change_point = as.integer(change_point),
                 p_value = as.numeric(p_value), n = as.integer(n)),
            class = "pettitt_fit")
}

make_module_meta <- function() {
  structure(list(slug = "pettitt_change_point_r_d69", version = 1L), class = "r_mod_meta")
}
