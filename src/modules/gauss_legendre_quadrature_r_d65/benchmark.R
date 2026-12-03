source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
t0 <- proc.time()[["elapsed"]]
sink <- 0.0
for (it in 1:50) {
  sink <- sink + fast_centered_ss(c(1.0, 2.0, 3.0, it))
}
ms <- (proc.time()[["elapsed"]] - t0) * 1000.0
cat(sprintf("gauss_legendre_quadrature_r_d65 ms=%.2f sink=%.4f\n", ms, sink))
