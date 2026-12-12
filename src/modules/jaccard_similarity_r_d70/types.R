set_similarity_result <- function(jaccard, dice, intersection, union_size, n_a, n_b) {
  structure(list(jaccard = as.numeric(jaccard), dice = as.numeric(dice),
                 intersection = as.integer(intersection),
                 union = as.integer(union_size), n_a = as.integer(n_a),
                 n_b = as.integer(n_b)), class = "set_similarity_fit")
}

make_module_meta <- function() {
  structure(list(slug = "jaccard_similarity_r_d70", version = 1L), class = "r_mod_meta")
}
