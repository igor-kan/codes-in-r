source("types.R")
source("errors.R")
source("validation.R")
source("core.R")
source("invariants.R")
check_numeric_vec(c(1.0, 2.0))
set.seed(6602)
x <- 1:20
y <- ifelse(x <= 10, 2 + 3 * x, -5 + 0.5 * x) + 0.05 * sin(x)
fit <- chow_test(x, y, 10L)
x1 <- x[1:10]
y1 <- y[1:10]
x2 <- x[11:20]
y2 <- y[11:20]
ssr_pooled <- sum(resid(lm(y ~ x))^2)
ssr_split <- sum(resid(lm(y1 ~ x1))^2) + sum(resid(lm(y2 ~ x2))^2)
ref_f <- ((ssr_pooled - ssr_split) / 2) / (ssr_split / 16)
stopifnot(abs(fit$f_stat - ref_f) < 1e-9)
stopifnot(abs(fit$ssr_pooled - ssr_pooled) < 1e-9)
stopifnot(abs(fit$ssr_segments - ssr_split) < 1e-9)
stopifnot(fit$df1 == 2L, fit$df2 == 16L)
stopifnot(fit$p_value >= 0, fit$p_value <= 1, fit$f_stat > 10)
flat <- 4 + 0.25 * x + 0.05 * cos(x)
same <- chow_test(x, flat, 10L)
ref_flat <- ((sum(resid(lm(flat ~ x))^2) -
  sum(resid(lm(flat[1:10] ~ x1))^2) -
  sum(resid(lm(flat[11:20] ~ x2))^2)) / 2) /
  ((sum(resid(lm(flat[1:10] ~ x1))^2) +
    sum(resid(lm(flat[11:20] ~ x2))^2)) / 16)
stopifnot(abs(same$f_stat - ref_flat) < 1e-9)
stopifnot(same$f_stat < fit$f_stat)
ensure_stat_invariant(TRUE)
