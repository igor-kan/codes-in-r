source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
permute <- function(v) {
  if (length(v) == 1L) {
    return(list(as.integer(v)))
  }
  out <- list()
  for (i in seq_along(v)) {
    rest <- permute(v[-i])
    for (p in rest) {
      out[[length(out) + 1L]] <- c(as.integer(v[i]), p)
    }
  }
  out
}
set.seed(6504)
for (trial in seq_len(15)) {
  n <- 1 + (trial %% 5)
  cost <- matrix(runif(n * n), n, n)
  fit <- hungarian_assignment(cost)
  stopifnot(length(fit$assignment) == n)
  stopifnot(all(sort(fit$assignment) == seq_len(n)))
  direct <- sum(cost[cbind(seq_len(n), fit$assignment)])
  stopifnot(abs(direct - fit$total_cost) < 1e-12)
  perms <- permute(seq_len(n))
  ref <- min(sapply(perms, function(p) sum(cost[cbind(seq_len(n), p)])))
  stopifnot(abs(fit$total_cost - ref) < 1e-10)
  shifted <- cost + 3.25
  moved <- hungarian_assignment(shifted)
  stopifnot(abs(moved$total_cost - (fit$total_cost + 3.25 * n)) < 1e-8)
}
