kappa_result <- function(po, pe, kappa, n, categories) {
  structure(list(po = as.numeric(po), pe = as.numeric(pe),
                 kappa = as.numeric(kappa), n = as.integer(n),
                 categories = as.integer(categories)),
            class = "kappa_fit")
}

make_module_meta <- function() {
  structure(list(slug = "cohen_kappa_agreement_r_d72", version = 1L), class = "r_mod_meta")
}
