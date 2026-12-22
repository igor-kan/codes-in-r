source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(7202)
for (trial in seq_len(40)) {
  n <- 1L + (trial %% 12L)
  x <- exp(rnorm(n, mean = trial / 5, sd = 1))
  r <- geometric_harmonic(x)
  stopifnot(r$harmonic <= r$geometric * (1 + 1e-10) + 1e-10)
  stopifnot(r$geometric <= r$arithmetic * (1 + 1e-10) + 1e-10)
  stopifnot(r$n == n)
  stopifnot(abs(r$arithmetic - mean(x)) < 1e-9 * max(1, abs(mean(x))))
  c_scale <- 0.5 + trial / 10
  scaled <- geometric_harmonic(c_scale * x)
  stopifnot(abs(scaled$geometric - c_scale * r$geometric) <
              1e-9 * max(1, abs(c_scale * r$geometric)))
  stopifnot(abs(scaled$harmonic - c_scale * r$harmonic) <
              1e-9 * max(1, abs(c_scale * r$harmonic)))
  perm <- geometric_harmonic(x[sample.int(n)])
  stopifnot(abs(perm$geometric - r$geometric) <
              1e-9 * max(1, abs(r$geometric)))
  stopifnot(abs(perm$harmonic - r$harmonic) <
              1e-9 * max(1, abs(r$harmonic)))
  const <- geometric_harmonic(rep(2.5 + trial, n))
  stopifnot(abs(const$harmonic - (2.5 + trial)) < 1e-12)
  stopifnot(abs(const$geometric - (2.5 + trial)) < 1e-12)
}
