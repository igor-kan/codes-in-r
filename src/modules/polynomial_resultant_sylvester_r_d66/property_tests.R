source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
poly_mul <- function(a, b) {
  out <- numeric(length(a) + length(b) - 1L)
  for (i in seq_along(a)) {
    span <- i:(i + length(b) - 1L)
    out[span] <- out[span] + a[i] * b
  }
  out
}
set.seed(6607)
for (trial in seq_len(12)) {
  dp <- 1L + (trial %% 3L)
  dq <- 1L + ((trial + 1L) %% 3L)
  p <- sample(-2:2, dp + 1L, replace = TRUE)
  q <- sample(-2:2, dq + 1L, replace = TRUE)
  if (p[1] == 0) p[1] <- 1
  if (q[1] == 0) q[1] <- 1
  fit <- polynomial_resultant(p, q)
  stopifnot(fit$degree_p == dp, fit$degree_q == dq)
  stopifnot(is.finite(fit$value))
  swapped <- polynomial_resultant(q, p)
  stopifnot(abs(swapped$value - (-1)^(dp * dq) * fit$value) <
            1e-8 * (1 + abs(fit$value)))
  factor_poly <- c(1, sample(-2:2, 1L))
  product_poly <- poly_mul(p, factor_poly)
  lhs <- polynomial_resultant(product_poly, q)$value
  rhs <- fit$value * polynomial_resultant(factor_poly, q)$value
  stopifnot(abs(lhs - rhs) < 1e-8 * (1 + abs(rhs)))
  with_common <- poly_mul(p, factor_poly)
  stopifnot(abs(polynomial_resultant(p, with_common)$value) < 1e-6)
  const <- 1L + (trial %% 4L)
  stopifnot(abs(polynomial_resultant(p, c(const))$value - const^dp) < 1e-8)
  stopifnot(abs(polynomial_resultant(c(const), p)$value - const^dp) < 1e-8)
}
