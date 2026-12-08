bicor_result <- function(bicor, med_x, med_y, n_eff) {
  structure(list(bicor = as.numeric(bicor), med_x = as.numeric(med_x),
                 med_y = as.numeric(med_y), n_eff = as.integer(n_eff)),
            class = "bicor_fit")
}

make_module_meta <- function() {
  structure(list(slug = "tukey_biweight_midcorrelation_r_d66", version = 1L), class = "r_mod_meta")
}
