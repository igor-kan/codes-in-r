kendall_tau_a <- function(x, y) {
  n <- length(x)
  c_cnt <- 0L
  d_cnt <- 0L
  for (i in 1:(n - 1L)) {
    for (j in (i + 1L):n) {
      s <- sign((x[j] - x[i]) * (y[j] - y[i]))
      if (s > 0) c_cnt <- c_cnt + 1L
      else if (s < 0) d_cnt <- d_cnt + 1L
    }
  }
  denom <- n * (n - 1L) / 2.0
  ktau_res(tau = (c_cnt - d_cnt) / denom, conc = c_cnt, disc = d_cnt)
}
