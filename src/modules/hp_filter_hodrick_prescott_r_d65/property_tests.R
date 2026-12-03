source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
roughness <- function(t) {
  n <- length(t)
  if (n < 3L) return(0.0)
  d2 <- t[3:n] - 2.0 * t[2:(n - 1L)] + t[1:(n - 2L)]
  sum(d2 * d2)
}
set.seed(6501)
for (trial in seq_len(10)) {
  n <- 6 + (trial %% 8)
  y <- cumsum(rnorm(n, 0, 0.5)) + rnorm(n, 0, 0.2)
  fit <- hp_filter(y, lambda = 1000)
  stopifnot(max(abs((fit$trend + fit$cycle) - y)) < 1e-12)
  stopifnot(abs(sum(fit$cycle)) < 1e-7 * (1 + sum(abs(y))))
  objective <- function(t) sum((y - t)^2) + 1000 * roughness(t)
  base <- objective(fit$trend)
  for (k in seq_len(3)) {
    perturbed <- fit$trend + rnorm(n, sd = 1e-3)
    stopifnot(base <= objective(perturbed) + 1e-8)
  }
  lams <- c(0, 1, 10, 100, 1000)
  rough <- numeric(length(lams))
  for (i in seq_along(lams)) {
    rough[i] <- roughness(hp_filter(y, lambda = lams[i])$trend)
  }
  for (i in 2:length(lams)) {
    stopifnot(rough[i] <= rough[i - 1L] + 1e-9 * (1 + rough[i - 1L]))
  }
  exact_zero <- hp_filter(y, lambda = 0)
  stopifnot(max(abs(exact_zero$trend - y)) < 1e-12)
}
