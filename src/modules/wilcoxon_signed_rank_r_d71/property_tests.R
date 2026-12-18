source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(7104)
for (trial in seq_len(50)) {
  n <- 1L + (trial %% 10L)
  d <- rnorm(n)
  d[sample.int(n, size = max(1L, n %/% 4L))] <- 0
  r <- signed_rank_test(d)
  m <- r$n
  stopifnot(r$w_plus >= 0, r$w_minus >= 0)
  stopifnot(abs(r$w_plus + r$w_minus - m * (m + 1) / 2) < 1e-9)
  stopifnot(abs(r$statistic - min(r$w_plus, r$w_minus)) < 1e-12)
  stopifnot(r$n + r$zeros == n)
  stopifnot(r$zeros == sum(d == 0))
  flipped <- signed_rank_test(-d)
  stopifnot(abs(flipped$w_plus - r$w_minus) < 1e-9)
  stopifnot(abs(flipped$w_minus - r$w_plus) < 1e-9)
  scaled <- signed_rank_test(3 * d)
  stopifnot(abs(scaled$w_plus - r$w_plus) < 1e-9)
  stopifnot(abs(scaled$w_minus - r$w_minus) < 1e-9)
}
