twoway_anova <- function(y, factor_a, factor_b) {
  y <- as.numeric(y)
  n <- length(y)
  if (n < 8L) {
    stop("need at least eight observations")
  }
  if (length(factor_a) != n || length(factor_b) != n) {
    stop("factors must match the response length")
  }
  if (any(!is.finite(y))) {
    stop("response must be finite")
  }
  A <- factor(factor_a)
  B <- factor(factor_b)
  a <- nlevels(A)
  b <- nlevels(B)
  if (a < 2L || b < 2L) {
    stop("each factor needs at least two levels")
  }
  counts <- table(A, B)
  if (length(unique(as.vector(counts))) != 1L) {
    stop("design must be balanced and complete")
  }
  reps <- as.numeric(counts[1, 1])
  if (reps < 2) {
    stop("each cell needs at least two replicates")
  }
  grand <- mean(y)
  mean_a <- tapply(y, A, mean)
  mean_b <- tapply(y, B, mean)
  cell <- tapply(y, list(A, B), mean)
  ss_a <- 0.0
  for (i in seq_len(a)) {
    ss_a <- ss_a + (mean_a[i] - grand)^2
  }
  ss_a <- ss_a * b * reps
  ss_b <- 0.0
  for (j in seq_len(b)) {
    ss_b <- ss_b + (mean_b[j] - grand)^2
  }
  ss_b <- ss_b * a * reps
  ss_ab <- 0.0
  for (i in seq_len(a)) {
    for (j in seq_len(b)) {
      ss_ab <- ss_ab + (cell[i, j] - mean_a[i] - mean_b[j] + grand)^2
    }
  }
  ss_ab <- ss_ab * reps
  fitted <- cell[cbind(as.integer(A), as.integer(B))]
  ss_e <- sum((y - fitted)^2)
  df_a <- a - 1L
  df_b <- b - 1L
  df_ab <- (a - 1L) * (b - 1L)
  df_e <- a * b * (reps - 1.0)
  ms_a <- ss_a / df_a
  ms_b <- ss_b / df_b
  ms_ab <- ss_ab / df_ab
  ms_e <- ss_e / df_e
  safe_f <- function(num, den) {
    if (den > 0) {
      return(num / den)
    }
    if (num <= 1e-14) {
      return(0.0)
    }
    Inf
  }
  f_a <- safe_f(ms_a, ms_e)
  f_b <- safe_f(ms_b, ms_e)
  f_ab <- safe_f(ms_ab, ms_e)
  twoway_anova_result(ss_a, ss_b, ss_ab, ss_e, df_a, df_b, df_ab, df_e,
                      ms_a, ms_b, ms_ab, ms_e, f_a, f_b, f_ab,
                      pf(f_a, df_a, df_e, lower.tail = FALSE),
                      pf(f_b, df_b, df_e, lower.tail = FALSE),
                      pf(f_ab, df_ab, df_e, lower.tail = FALSE),
                      n, reps)
}
