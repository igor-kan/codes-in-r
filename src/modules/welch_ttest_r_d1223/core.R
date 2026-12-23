welch_two_sample <- function(x, y) {
  n1 <- length(x); n2 <- length(y)
  v1 <- var(x) / n1; v2 <- var(y) / n2
  se <- sqrt(v1 + v2)
  t_val <- (mean(x) - mean(y)) / se
  df <- ((v1 + v2)^2) / ((v1^2) / (n1 - 1) + (v2^2) / (n2 - 1))
  p <- 2.0 * pt(-abs(t_val), df = df)
  welch_res(t_stat = t_val, df = df, p_val = p)
}
