lloyd_result <- function(centers, labels, inertia, iterations) {
  structure(list(centers = centers, labels = labels, inertia = inertia,
                 iterations = iterations), class = "lloyd_kmeans")
}

make_module_meta <- function() {
  structure(list(slug = "kmeans_lloyd_r_d62", version = 1L), class = "r_mod_meta")
}
