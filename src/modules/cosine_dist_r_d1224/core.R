cosine_sim_matrix <- function(X) {
  M <- as.matrix(X)
  nrms <- sqrt(rowSums(M * M))
  U <- M / nrms
  cos_obj(sim = tcrossprod(U), n_rows = nrow(M))
}
