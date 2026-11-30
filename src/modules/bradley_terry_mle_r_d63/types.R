bradley_terry_result <- function(strengths, loglik, iterations, wins) {
  structure(list(strengths = strengths, loglik = loglik,
                 iterations = iterations, wins = wins),
            class = "bradley_terry_fit")
}

make_module_meta <- function() {
  structure(list(slug = "bradley_terry_mle_r_d63", version = 1L), class = "r_mod_meta")
}
