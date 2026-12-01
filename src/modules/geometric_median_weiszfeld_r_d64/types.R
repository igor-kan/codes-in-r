geometric_median_result <- function(median, iterations, converged) {
  structure(list(median = median, iterations = iterations,
                 converged = converged), class = "geometric_median_fit")
}

make_module_meta <- function() {
  structure(list(slug = "geometric_median_weiszfeld_r_d64", version = 1L), class = "r_mod_meta")
}
