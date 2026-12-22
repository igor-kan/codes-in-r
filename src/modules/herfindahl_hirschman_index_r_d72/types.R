hhi_result <- function(hhi, effective_n, n, total) {
  structure(list(hhi = as.numeric(hhi), effective_n = as.numeric(effective_n),
                 n = as.integer(n), total = as.numeric(total)),
            class = "hhi_fit")
}

make_module_meta <- function() {
  structure(list(slug = "herfindahl_hirschman_index_r_d72", version = 1L), class = "r_mod_meta")
}
