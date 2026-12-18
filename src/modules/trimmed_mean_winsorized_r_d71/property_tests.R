source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(7103)
for (trial in seq_len(40)) {
  n <- 2L + (trial %% 11L)
  x <- rnorm(n, mean = 0, sd = 3) + trial
  p <- (trial %% 4L) / 10
  r <- trimmed_mean_winsorized(x, p)
  stopifnot(r$trimmed_mean >= min(x) - 1e-12, r$trimmed_mean <= max(x) + 1e-12)
  stopifnot(r$winsorized_mean >= min(x) - 1e-12, r$winsorized_mean <= max(x) + 1e-12)
  perm <- trimmed_mean_winsorized(sample(x), p)
  stopifnot(abs(perm$trimmed_mean - r$trimmed_mean) < 1e-12)
  stopifnot(abs(perm$winsorized_mean - r$winsorized_mean) < 1e-12)
  stopifnot(r$removed_each == floor(n * p))
  stopifnot(r$n == n)
  r0 <- trimmed_mean_winsorized(x, 0)
  stopifnot(abs(r0$trimmed_mean - mean(x)) < 1e-12)
  stopifnot(abs(r0$winsorized_mean - mean(x)) < 1e-12)
}
