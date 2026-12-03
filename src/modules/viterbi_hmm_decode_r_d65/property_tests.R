source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
path_logprob <- function(path, log_pi, log_A, log_B) {
  tn <- length(path)
  lp <- log_pi[path[1L]] + log_B[1L, path[1L]]
  if (tn >= 2L) {
    for (t in 2:tn) {
      lp <- lp + log_A[path[t - 1L], path[t]] + log_B[t, path[t]]
    }
  }
  lp
}
set.seed(6506)
for (trial in seq_len(12)) {
  k <- 2L + (trial %% 2L)
  tn <- 3L + (trial %% 2L)
  pi <- runif(k)
  pi <- pi / sum(pi)
  trans <- matrix(runif(k * k), k, k)
  trans <- trans / rowSums(trans)
  emit <- matrix(runif(tn * k), tn, k)
  emit <- emit / rowSums(emit)
  log_pi <- log(pi)
  log_A <- log(trans)
  log_B <- log(emit)
  fit <- viterbi_decode(log_pi, log_A, log_B)
  stopifnot(length(fit$path) == tn)
  stopifnot(all(fit$path >= 1L), all(fit$path <= k))
  stopifnot(abs(path_logprob(fit$path, log_pi, log_A, log_B) - fit$log_prob) < 1e-10)
  grid <- as.matrix(expand.grid(rep(list(seq_len(k)), tn)))
  best <- -Inf
  for (r in seq_len(nrow(grid))) {
    cand <- as.integer(grid[r, ])
    val <- path_logprob(cand, log_pi, log_A, log_B)
    if (val > best) {
      best <- val
    }
  }
  stopifnot(abs(best - fit$log_prob) < 1e-9)
}
