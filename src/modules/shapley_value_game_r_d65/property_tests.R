source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(6502)
for (trial in seq_len(15)) {
  n <- 2 + (trial %% 4)
  total <- bitwShiftL(1L, n)
  vals <- runif(total)
  game <- function(mask) vals[mask + 1L]
  fit <- shapley_values(game, n)
  stopifnot(length(fit$values) == n)
  stopifnot(all(is.finite(fit$values)))
  full <- total - 1L
  stopifnot(abs(sum(fit$values) - (vals[full + 1L] - vals[1L])) < 1e-9)
  low <- bitwShiftL(1L, n) - 1L
  padded <- function(mask) vals[bitwAnd(mask, low) + 1L]
  fit2 <- shapley_values(padded, n + 1L)
  stopifnot(abs(fit2$values[n + 1L]) < 1e-9)
  stopifnot(max(abs(fit2$values[seq_len(n)] - fit$values)) < 1e-9)
  additive <- runif(n)
  additive_value <- function(mask) {
    s <- 0.0
    for (i in seq_along(additive)) {
      if (bitwAnd(mask, bitwShiftL(1L, i - 1L)) != 0L) s <- s + additive[i]
    }
    s
  }
  afit <- shapley_values(additive_value, n)
  stopifnot(max(abs(afit$values - additive)) < 1e-9)
}
