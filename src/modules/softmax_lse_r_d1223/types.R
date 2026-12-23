lse_out <- function(lse, probs) {
  structure(list(lse = lse, probs = probs), class = "lse_softmax")
}

make_module_meta <- function() {
  structure(list(slug = "softmax_lse_r_d1223", version = 1L), class = "r_mod_meta")
}
