source("types.R")
source("errors.R")
source("validation.R")
source("core.R")
source("invariants.R")
check_numeric_vec(c(1.0, 2.0))
y <- c(4, 3, 5, 6, 7, 8, 9, 8)
fit <- hp_filter(y, lambda = 1600)
n <- length(y)
D <- matrix(0.0, n - 2L, n)
for (i in seq_len(n - 2L)) {
  D[i, i] <- 1.0
  D[i, i + 1L] <- -2.0
  D[i, i + 2L] <- 1.0
}
ref <- as.numeric(solve(diag(n) + 1600 * crossprod(D), y))
stopifnot(max(abs(fit$trend - ref)) < 1e-10)
stopifnot(max(abs(fit$cycle - (y - ref))) < 1e-12)
stopifnot(abs(sum(fit$cycle)) < 1e-8)
const <- hp_filter(rep(2.5, 8), lambda = 100)
stopifnot(max(abs(const$trend - 2.5)) < 1e-12)
stopifnot(max(abs(const$cycle)) < 1e-12)
linear <- hp_filter(3 + 0.5 * (1:9), lambda = 500)
stopifnot(max(abs(linear$cycle)) < 1e-8)
zero <- hp_filter(c(1, -2, 4, 0), lambda = 0)
stopifnot(max(abs(zero$trend - c(1, -2, 4, 0))) < 1e-12)
short <- hp_filter(c(7, 8), lambda = 1600)
stopifnot(max(abs(short$cycle)) < 1e-12)
ensure_stat_invariant(TRUE)
