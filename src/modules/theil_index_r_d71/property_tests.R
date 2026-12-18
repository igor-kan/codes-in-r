source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(7102)
for (trial in seq_len(40)) {
  n <- 1L + (trial %% 12L)
  x <- rexp(n) + 0.01
  r <- theil_index(x)
  stopifnot(r$theil >= -1e-12)
  stopifnot(abs(theil_index(sample(x))$theil - r$theil) < 1e-12)
  stopifnot(abs(theil_index(4 * x)$theil - r$theil) < 1e-10)
  stopifnot(abs(r$mean_value - mean(x)) < 1e-10)
  stopifnot(abs(theil_index(rep(3.0, n))$theil) < 1e-12)
  stopifnot(r$n == n)
}
