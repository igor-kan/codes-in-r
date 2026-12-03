somers_d_result <- function(d_yx, d_xy, concordant, discordant, tie_x, tie_y) {
  structure(list(d_yx = as.numeric(d_yx), d_xy = as.numeric(d_xy),
                 concordant = as.numeric(concordant),
                 discordant = as.numeric(discordant),
                 tie_x = as.numeric(tie_x), tie_y = as.numeric(tie_y)),
            class = "somers_d_fit")
}

make_module_meta <- function() {
  structure(list(slug = "somers_d_ordinal_r_d65", version = 1L), class = "r_mod_meta")
}
