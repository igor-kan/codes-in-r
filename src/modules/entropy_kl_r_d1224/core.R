entropy_and_kl <- function(p, q) {
  p <- as.numeric(p) / sum(p)
  q <- as.numeric(q) / sum(q)
  nz <- p > 0
  hp <- -sum(p[nz] * log(p[nz]))
  kl <- sum(p[nz] * log(p[nz] / q[nz]))
  info_res(entropy_p = hp, kl_pq = kl)
}
