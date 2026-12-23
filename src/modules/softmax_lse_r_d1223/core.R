stable_softmax <- function(x) {
  m <- max(x)
  ex <- exp(x - m)
  s <- sum(ex)
  lse_out(lse = m + log(s), probs = ex / s)
}
