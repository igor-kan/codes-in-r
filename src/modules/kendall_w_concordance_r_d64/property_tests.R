source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
reference_w <- function(s) {
  s <- as.matrix(s)
  n <- nrow(s); m <- ncol(s)
  ranks <- apply(s, 2L, rank, ties.method = "average")
  total <- sum((rowSums(ranks) - m * (n + 1) / 2)^2)
  tie_sum <- 0
  for (j in seq_len(m)) {
    counts <- table(ranks[, j])
    tie_sum <- tie_sum + sum(counts^3 - counts)
  }
  12 * total / (m^2 * (n^3 - n) - m * tie_sum)
}
set.seed(4242)
for (trial in seq_len(15)) {
  n <- 3 + (trial %% 6)
  m <- 2 + (trial %% 5)
  base <- rnorm(n)
  s <- matrix(0, n, m)
  for (j in seq_len(m)) {
    s[, j] <- base + rnorm(n, sd = 0.25 * j)
  }
  fit <- kendall_w_concordance(s)
  stopifnot(abs(fit$w - min(1, max(0, reference_w(s)))) < 1e-12)
  stopifnot(fit$w >= 0, fit$w <= 1)
  perm <- sample(seq_len(n))
  shuffled <- kendall_w_concordance(s[perm, ])
  stopifnot(abs(shuffled$w - fit$w) < 1e-10)
  tied <- s
  tied[, 1] <- round(tied[, 1])
  tied_fit <- kendall_w_concordance(tied)
  stopifnot(tied_fit$w >= 0, tied_fit$w <= 1)
}
