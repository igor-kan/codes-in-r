source("types.R")
source("errors.R")
source("validation.R")
source("core.R")
source("invariants.R")
check_numeric_vec(c(1.0, 2.0))
n <- 40
y <- sin(seq_len(n) / 3.0)
x <- numeric(n)
x[1] <- 0.0
for (t in 2:n) {
  x[t] <- 0.5 * x[t - 1] + 0.8 * y[t - 1]
}
fit <- granger_causality(x, y, 1L)
stopifnot(fit$df1 == 1L)
stopifnot(fit$df2 == fit$n - 3L)
stopifnot(fit$statistic >= 0.0)
stopifnot(fit$p.value >= 0.0, fit$p.value <= 1.0)
stopifnot(fit$statistic > 5.0)
stopifnot(fit$p.value < 0.05)
dup <- granger_causality(x, x, 1L)
stopifnot(dup$statistic < 1e-6)
auto <- numeric(50)
auto[1] <- 1.0
for (t in 2:50) {
  auto[t] <- 0.7 * auto[t - 1]
}
self <- granger_causality(auto, rev(auto), 2L)
stopifnot(self$df1 == 2L)
stopifnot(self$statistic >= 0.0)
stopifnot(self$p.value >= 0.0, self$p.value <= 1.0)
ensure_stat_invariant(TRUE)
