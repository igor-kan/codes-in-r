source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(7303)
for (trial in seq_len(40)) {
  n <- 2L + (trial %% 10L)
  k <- 2L + (trial %% 3L)
  m <- 2L + (trial %% 4L)
  base <- sample(seq_len(k) - 1L, n, replace = TRUE)
  counts <- matrix(0, n, k)
  for (i in seq_len(n)) {
    picks <- sample(seq_len(k) - 1L, m, replace = TRUE, prob = rep(1, k))
    picks[1] <- base[i]
    for (v in picks) counts[i, v + 1L] <- counts[i, v + 1L] + 1
  }
  r <- fleiss_kappa(counts)
  stopifnot(r$kappa <= 1 + 1e-12)
  stopifnot(r$p_bar >= -1e-12, r$p_bar <= 1 + 1e-12)
  stopifnot(r$p_e >= -1e-12, r$p_e <= 1 + 1e-12)
  stopifnot(r$n_subjects == n, r$n_raters == m, r$categories == k)
  perm_rows <- sample.int(n)
  pr <- fleiss_kappa(counts[perm_rows, , drop = FALSE])
  stopifnot(abs(pr$kappa - r$kappa) < 1e-10)
  perm_cols <- sample.int(k)
  pc <- fleiss_kappa(counts[, perm_cols, drop = FALSE])
  stopifnot(abs(pc$kappa - r$kappa) < 1e-10)
  perfect_mat <- matrix(0, n, k)
  for (i in seq_len(n)) perfect_mat[i, ((i - 1L) %% k) + 1L] <- m
  stopifnot(abs(fleiss_kappa(perfect_mat)$kappa - 1) < 1e-12)
}
