source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
reference_ad <- function(x) {
  n <- length(x)
  z <- sort((x - mean(x)) / sd(x))
  p <- pmin(pmax(pnorm(z), 1e-15), 1 - 1e-15)
  total <- 0.0
  for (i in seq_len(n)) {
    total <- total + (2 * i - 1) * (log(p[i]) + log(1 - p[n + 1 - i]))
  }
  -n - total / n
}
set.seed(771)
for (trial in seq_len(15)) {
  n <- 5 + (trial %% 11)
  x <- rnorm(n, mean = 3, sd = 2)
  fit <- ad_normality(x)
  stopifnot(abs(fit$statistic - reference_ad(x)) < 1e-12)
  stopifnot(fit$statistic >= 0)
  stopifnot(fit$adjusted >= fit$statistic - 1e-12)
  shifted <- ad_normality(-2.5 * x + 100)
  stopifnot(abs(shifted$statistic - fit$statistic) < 1e-10)
}
