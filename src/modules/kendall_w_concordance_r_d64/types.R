kendall_w_result <- function(w, s, n, m) {
  structure(list(w = w, s = s, n = n, m = m), class = "kendall_w_fit")
}

make_module_meta <- function() {
  structure(list(slug = "kendall_w_concordance_r_d64", version = 1L), class = "r_mod_meta")
}
