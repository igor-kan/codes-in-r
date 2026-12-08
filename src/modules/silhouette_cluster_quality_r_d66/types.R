silhouette_result <- function(scores, average, cluster) {
  structure(list(scores = as.numeric(scores), average = as.numeric(average),
                 cluster = cluster),
            class = "silhouette_fit")
}

make_module_meta <- function() {
  structure(list(slug = "silhouette_cluster_quality_r_d66", version = 1L), class = "r_mod_meta")
}
