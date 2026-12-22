mi_result <- function(mutual_info, entropy_x, entropy_y, n) {
  structure(list(mutual_info = as.numeric(mutual_info),
                 entropy_x = as.numeric(entropy_x),
                 entropy_y = as.numeric(entropy_y),
                 n = as.integer(n)), class = "mi_fit")
}

make_module_meta <- function() {
  structure(list(slug = "mutual_information_discrete_r_d72", version = 1L), class = "r_mod_meta")
}
