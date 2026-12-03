viterbi_result <- function(path, log_prob) {
  structure(list(path = as.integer(path), log_prob = as.numeric(log_prob)),
            class = "viterbi_fit")
}

make_module_meta <- function() {
  structure(list(slug = "viterbi_hmm_decode_r_d65", version = 1L), class = "r_mod_meta")
}
