source("types.R")
source("errors.R")
source("validation.R")
source("core.R")
source("invariants.R")
check_numeric_vec(c(1.0, 2.0))
x <- c(1, 2, 3, 4, 5, 6, 7)
y <- 3.0 + 2.0 * x
y[7] <- 500.0
f <- theil_sen_fit(x, y)
stopifnot(abs(f$slope - 2.0) < 1e-12)
stopifnot(abs(f$intercept - 3.0) < 1e-12)
ensure_stat_invariant(TRUE)
