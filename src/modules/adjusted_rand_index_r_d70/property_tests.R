source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
pairwise_ari <- function(a, b) {
  n <- length(a)
  n11 <- 0; n00 <- 0; n10 <- 0; n01 <- 0
  if (n >= 2L) {
    for (i in seq_len(n - 1L)) {
      for (j in (i + 1L):n) {
        sa <- a[i] == a[j]
        sb <- b[i] == b[j]
        if (sa && sb) n11 <- n11 + 1
        else if (!sa && !sb) n00 <- n00 + 1
        else if (sa) n10 <- n10 + 1
        else n01 <- n01 + 1
      }
    }
  }
  num <- 2 * (n00 * n11 - n01 * n10)
  den <- (n00 + n01) * (n01 + n11) + (n00 + n10) * (n10 + n11)
  if (abs(den) < 1e-12) {
    if (n10 == 0 && n01 == 0) 1.0 else 0.0
  } else {
    num / den
  }
}
set.seed(7003)
for (trial in seq_len(40)) {
  n <- 2L + trial
  a <- sample(1:3, n, replace = TRUE)
  b <- sample(1:3, n, replace = TRUE)
  fit <- adjusted_rand_index(a, b)
  ref <- pairwise_ari(a, b)
  stopifnot(abs(fit$ari - ref) < 1e-9)
  stopifnot(fit$ari <= 1 + 1e-9)
  stopifnot(fit$rand >= -1e-12, fit$rand <= 1 + 1e-12)
  stopifnot(fit$n == n)
  stopifnot(abs(adjusted_rand_index(b, a)$ari - fit$ari) < 1e-9)
  stopifnot(abs(adjusted_rand_index(a, a)$ari - 1) < 1e-12)
  stopifnot(abs(adjusted_rand_index(a, a)$rand - 1) < 1e-12)
}
