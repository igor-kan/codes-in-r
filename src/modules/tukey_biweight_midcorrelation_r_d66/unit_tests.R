source("types.R")
source("errors.R")
source("validation.R")
source("core.R")
source("invariants.R")
check_numeric_vec(c(1.0, 2.0))
x <- 1:8
y <- 2 * x + 1
fit <- tukey_biweight_midcorrelation(x, y)
stopifnot(abs(fit$bicor - 1.0) < 1e-12)
back <- tukey_biweight_midcorrelation(x, -3 * x + 7)
stopifnot(abs(back$bicor + 1.0) < 1e-12)
swap <- tukey_biweight_midcorrelation(y, x)
stopifnot(abs(swap$bicor - fit$bicor) < 1e-12)
stopifnot(fit$n_eff == 8L)
x2 <- 1:10
y2 <- x2
y2[10] <- 1000
robust <- tukey_biweight_midcorrelation(x2, y2)
plain <- cor(x2, y2)
stopifnot(robust$bicor > 0.8, robust$bicor < 1.0, robust$bicor > plain)
ensure_stat_invariant(TRUE)
