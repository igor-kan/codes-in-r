db_index_result <- function(index, k, n, dims) {
  structure(list(index = as.numeric(index), k = as.integer(k),
                 n = as.integer(n), dims = as.integer(dims)),
            class = "db_index_fit")
}

make_module_meta <- function() {
  structure(list(slug = "davies_bouldin_index_r_d69", version = 1L), class = "r_mod_meta")
}
