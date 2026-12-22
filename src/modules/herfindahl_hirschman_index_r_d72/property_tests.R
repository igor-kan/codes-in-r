source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(7207)
for (trial in seq_len(40)) {
  n <- 1L + (trial %% 9L)
  x <- rexp(n) + 0.01
  if (trial %% 3L == 0L && n > 1L) x[1] <- 0
  r <- herfindahl_index(x)
  stopifnot(r$hhi >= 1 / n - 1e-12, r$hhi <= 1 + 1e-12)
  stopifnot(abs(r$effective_n - 1 / r$hhi) < 1e-12)
  stopifnot(r$n == n, abs(r$total - sum(x)) < 1e-10)
  scaled <- herfindahl_index(4.2 * x)
  stopifnot(abs(scaled$hhi - r$hhi) < 1e-12)
  perm <- herfindahl_index(x[sample.int(n)])
  stopifnot(abs(perm$hhi - r$hhi) < 1e-12)
  zero_ext <- herfindahl_index(c(x, 0, 0))
  stopifnot(abs(zero_ext$hhi - r$hhi) < 1e-12)
  equal <- herfindahl_index(rep(5, n))
  stopifnot(abs(equal$hhi - 1 / n) < 1e-12)
}
