source("types.R")
source("errors.R")
source("validation.R")
source("core.R")
source("invariants.R")
check_numeric_vec(c(1.0, 2.0))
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
log_pi <- log(c(0.999, 0.001))
log_A <- log(matrix(c(0.5, 0.5, 0.5, 0.5), 2, 2, byrow = TRUE))
log_B <- matrix(log(c(0.999, 0.001, 0.999, 0.001, 0.001, 0.999)),
                nrow = 3, byrow = TRUE)
fit <- viterbi_decode(log_pi, log_A, log_B)
stopifnot(identical(fit$path, c(1L, 1L, 2L)))
stopifnot(abs(fit$log_prob - path_logprob(fit$path, log_pi, log_A, log_B)) < 1e-12)
single <- viterbi_decode(log(c(0.3, 0.7)),
                         matrix(log(c(0.5, 0.5, 0.5, 0.5)), 2, 2),
                         matrix(log(c(0.1, 0.9)), nrow = 1))
stopifnot(identical(single$path, 2L))
stopifnot(abs(single$log_prob - (log(0.7) + log(0.9))) < 1e-12)
ensure_stat_invariant(TRUE)
