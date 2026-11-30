source("types.R")
source("errors.R")
source("fast_path.R")
source("core.R")
stopifnot(abs(fast_centered_ss(c(1, 2, 3)) - 2.0) < 1e-12)
bt_loglik_ref <- function(w, p) {
  n <- nrow(w)
  s <- 0.0
  for (i in seq_len(n - 1L)) {
    for (j in (i + 1L):n) {
      total <- w[i, j] + w[j, i]
      if (total > 0) {
        s <- s + w[i, j] * log(p[i] / (p[i] + p[j]))
        s <- s + w[j, i] * log(p[j] / (p[i] + p[j]))
      }
    }
  }
  s
}
w <- matrix(0.0, 4, 4)
w[1, 2] <- 5
w[2, 1] <- 1
w[1, 3] <- 3
w[3, 1] <- 2
w[1, 4] <- 6
w[4, 1] <- 0
w[2, 3] <- 4
w[3, 2] <- 3
w[2, 4] <- 5
w[4, 2] <- 2
w[3, 4] <- 2
w[4, 3] <- 2
fit <- bradley_terry(w)
stopifnot(all(fit$strengths > 0))
stopifnot(abs(sum(fit$strengths) - 1.0) < 1e-10)
stopifnot(abs(fit$loglik - bt_loglik_ref(w, fit$strengths)) < 1e-10)
uniform <- rep(0.25, 4)
stopifnot(fit$loglik >= bt_loglik_ref(w, uniform) - 1e-10)
scaled <- bradley_terry(7.0 * w)
stopifnot(max(abs(scaled$strengths - fit$strengths)) < 1e-8)
stopifnot(abs(scaled$loglik - 7.0 * fit$loglik) < 1e-6)
perm <- c(3L, 1L, 4L, 2L)
wp <- w[perm, perm]
fitp <- bradley_terry(wp)
stopifnot(max(abs(fitp$strengths - fit$strengths[perm])) < 1e-8)
for (a in c(1L, 4L, 9L)) {
  for (b in c(2L, 5L)) {
    two <- matrix(c(0, b, a, 0), 2, 2)
    ft <- bradley_terry(two)
    stopifnot(abs(ft$strengths[1] - a / (a + b)) < 1e-9)
    stopifnot(abs(ft$strengths[2] - b / (a + b)) < 1e-9)
  }
}
