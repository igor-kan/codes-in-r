source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
X <- matrix(c(1, 2, 3, 4, 5, 6, 7, 8, 10), nrow = 3, byrow = TRUE)
S <- cosine_sim_matrix(X)$sim
stopifnot(max(abs(diag(S) - 1.0)) < 1e-12)
stopifnot(max(abs(S - t(S))) < 1e-12)
