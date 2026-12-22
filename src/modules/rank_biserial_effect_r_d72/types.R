rb_result <- function(u_stat, rank_biserial, n1, n2) {
  structure(list(u_stat = as.numeric(u_stat),
                 rank_biserial = as.numeric(rank_biserial),
                 n1 = as.integer(n1), n2 = as.integer(n2)),
            class = "rank_biserial_fit")
}

make_module_meta <- function() {
  structure(list(slug = "rank_biserial_effect_r_d72", version = 1L), class = "r_mod_meta")
}
