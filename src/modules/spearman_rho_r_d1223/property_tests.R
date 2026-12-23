source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
x <- c(10, 20, 30, 40, 50)
y <- c(5, 15, 12, 25, 40)
r1 <- spearman_rho(x, y)$rho
r2 <- spearman_rho(x^3, log(y))$rho
stopifnot(abs(r1 - r2) < 1e-12)
