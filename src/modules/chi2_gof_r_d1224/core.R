chi2_goodness <- function(obs, exp_prob) {
  o <- as.numeric(obs)
  e <- sum(o) * (as.numeric(exp_prob) / sum(exp_prob))
  stat <- sum(((o - e)^2) / e)
  df <- length(o) - 1L
  chi2_res(stat = stat, df = df, p_val = pchisq(stat, df = df, lower.tail = FALSE))
}
