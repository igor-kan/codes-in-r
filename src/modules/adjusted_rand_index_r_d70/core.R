adjusted_rand_index <- function(true_labels, pred_labels) {
  true_labels <- as.vector(true_labels)
  pred_labels <- as.vector(pred_labels)
  if (length(true_labels) != length(pred_labels)) {
    stop("label vectors must have equal length")
  }
  n <- length(true_labels)
  if (n < 1L) {
    stop("need at least one observation")
  }
  tt <- table(true_labels, pred_labels)
  comb2 <- function(k) k * (k - 1) / 2
  sum_comb <- sum(comb2(as.numeric(tt)))
  row_comb <- sum(comb2(as.numeric(rowSums(tt))))
  col_comb <- sum(comb2(as.numeric(colSums(tt))))
  total <- comb2(n)
  expected <- if (total > 0) row_comb * col_comb / total else 0
  max_index <- 0.5 * (row_comb + col_comb)
  denom <- max_index - expected
  ari <- if (abs(denom) < 1e-12) {
    if (abs(sum_comb - expected) < 1e-12) 1.0 else 0.0
  } else {
    (sum_comb - expected) / denom
  }
  different_both <- total - row_comb - col_comb + sum_comb
  rand <- if (total > 0) (sum_comb + different_both) / total else 1.0
  ari_result(ari, rand, n)
}
