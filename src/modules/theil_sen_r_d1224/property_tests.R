source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
x <- 1:6
y <- -1.0 + 4.0 * x
f <- theil_sen_fit(x, y)
stopifnot(abs(f$slope - 4.0) < 1e-12)
stopifnot(abs(f$intercept + 1.0) < 1e-12)
