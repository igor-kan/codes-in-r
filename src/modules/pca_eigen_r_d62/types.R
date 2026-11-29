pca_result <- function(values, vectors, scores, total_variance) {
  structure(list(values = values, vectors = vectors, scores = scores,
                 total_variance = total_variance), class = "pca_eigen")
}

make_module_meta <- function() {
  structure(list(slug = "pca_eigen_r_d62", version = 1L), class = "r_mod_meta")
}
