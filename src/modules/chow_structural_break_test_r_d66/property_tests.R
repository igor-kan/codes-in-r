source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(6603)
for (trial in seq_len(12)) {
  n <- 14 + (trial %% 10)
  x <- sort(runif(n, -2, 2))
  y <- 1 + 0.5 * x + rnorm(n, sd = 0.3)
  split <- 5 + (trial %% (n - 9))
  fit <- chow_test(x, y, split)
  stopifnot(is.finite(fit$f_stat), fit$f_stat >= 0)
  stopifnot(fit$df1 == 2L, fit$df2 == n - 4L)
  x1 <- x[1:split]
  y1 <- y[1:split]
  x2 <- x[(split + 1L):n]
  y2 <- y[(split + 1L):n]
  ssr_pooled <- sum(resid(lm(y ~ x))^2)
  ssr_split <- sum(resid(lm(y1 ~ x1))^2) + sum(resid(lm(y2 ~ x2))^2)
  ref <- ((ssr_pooled - ssr_split) / 2) / (ssr_split / (n - 4))
  stopifnot(abs(fit$f_stat - ref) < 1e-8 * (1 + abs(ref)))
  shifted <- chow_test(x, y + 7.5, split)
  stopifnot(abs(shifted$f_stat - fit$f_stat) < 1e-8 * (1 + abs(fit$f_stat)))
  scaled <- chow_test(x, 3 * y, split)
  stopifnot(abs(scaled$f_stat - fit$f_stat) < 1e-8 * (1 + abs(fit$f_stat)))
  reversed <- chow_test(x, -y, split)
  stopifnot(abs(reversed$f_stat - fit$f_stat) < 1e-8 * (1 + abs(fit$f_stat)))
  stopifnot(fit$p_value >= 0, fit$p_value <= 1)
}
