yule_result <- function(q, ad, bc, total) {
  structure(list(q = as.numeric(q), ad = as.numeric(ad),
                 bc = as.numeric(bc), total = as.numeric(total)),
            class = "yule_q_fit")
}

make_module_meta <- function() {
  structure(list(slug = "yule_q_association_d73", version = 1L), class = "r_mod_meta")
}
