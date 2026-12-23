fleiss_result <- function(kappa, p_bar, p_e, n_subjects, n_raters, categories) {
  structure(list(kappa = as.numeric(kappa), p_bar = as.numeric(p_bar),
                 p_e = as.numeric(p_e), n_subjects = as.integer(n_subjects),
                 n_raters = as.integer(n_raters),
                 categories = as.integer(categories)), class = "fleiss_fit")
}

make_module_meta <- function() {
  structure(list(slug = "fleiss_kappa_agreement_d73", version = 1L), class = "r_mod_meta")
}
