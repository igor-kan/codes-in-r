source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
set.seed(42)
x <- rnorm(25)
y <- 4.0 * x - 1.0 + rnorm(25, sd = 0.01)
fit <- theil_sen_fit(x, y)
stopifnot(is.finite(fit$slope), is.finite(fit$intercept))
stopifnot(fit$n_pairs == 25L * 24L / 2L)
a <- 3.0
b <- -2.0
cc <- 5.0
dd <- 7.0
fit2 <- theil_sen_fit(a * x + b, cc * y + dd)
stopifnot(abs(fit2$slope - (cc / a) * fit$slope) < 1e-10)
stopifnot(abs(fit2$intercept - (cc * fit$intercept + dd - (cc / a) * fit$slope * b)) < 1e-9)
stopifnot(abs(fit$slope - 4.0) < 0.05)
stopifnot(all(is.finite(fit$slope)), all(is.finite(fit$intercept)))
