source("types.R")
source("errors.R")
source("validation.R")
source("core.R")
source("invariants.R")
check_numeric_vec(c(1.0, 2.0))
additive_game <- function(weights) {
  force(weights)
  function(mask) {
    total <- 0.0
    for (i in seq_along(weights)) {
      if (bitwAnd(mask, bitwShiftL(1L, i - 1L)) != 0L) {
        total <- total + weights[i]
      }
    }
    total
  }
}
fit <- shapley_values(additive_game(c(1, 2, 3)), 3)
stopifnot(max(abs(fit$values - c(1, 2, 3))) < 1e-12)
stopifnot(abs(sum(fit$values) - 6) < 1e-12)
majority_game <- function(mask) as.numeric(popcount_bits(mask) >= 2L)
fit2 <- shapley_values(majority_game, 3)
stopifnot(max(abs(fit2$values - 1 / 3)) < 1e-12)
stopifnot(abs(sum(fit2$values) - 1) < 1e-12)
one <- shapley_values(additive_game(7), 1)
stopifnot(abs(one$values[1] - 7) < 1e-12)
ensure_stat_invariant(TRUE)
