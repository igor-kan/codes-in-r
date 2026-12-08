box_m_test <- function(data, groups) {
  data <- as.matrix(data)
  if (!is.numeric(data)) {
    stop("data must be numeric")
  }
  n <- nrow(data)
  p <- ncol(data)
  if (length(groups) != n) {
    stop("groups must match the number of rows")
  }
  if (p < 1L || n < 2L) {
    stop("need at least one column and two rows")
  }
  if (any(!is.finite(data))) {
    stop("observations must be finite")
  }
  grp <- factor(groups)
  k <- nlevels(grp)
  if (k < 2L) {
    stop("need at least two groups")
  }
  covs <- vector("list", k)
  dfs <- numeric(k)
  logdets <- numeric(k)
  for (i in seq_len(k)) {
    idx <- which(grp == levels(grp)[i])
    ni <- length(idx)
    if (ni - 1 < p) {
      stop("each group needs more observations than variables")
    }
    if (p == 1L) {
      S <- matrix(var(data[idx, 1]), 1L, 1L)
    } else {
      S <- cov(data[idx, , drop = FALSE])
    }
    if (det(S) <= 0) {
      stop("group covariance must be positive definite")
    }
    covs[[i]] <- S
    dfs[i] <- ni - 1
    logdets[i] <- determinant(S, logarithm = TRUE)$modulus[1]
  }
  df_total <- sum(dfs)
  pooled <- Reduce(`+`, Map(function(S, d) d * S, covs, dfs)) / df_total
  logdet_pooled <- determinant(pooled, logarithm = TRUE)$modulus[1]
  stat <- df_total * logdet_pooled - sum(dfs * logdets)
  correction <- (2 * p^2 + 3 * p - 1) / (6 * (p + 1) * (k - 1)) *
    (sum(1 / dfs) - 1 / df_total)
  chi_stat <- stat * (1 - correction)
  df <- (k - 1) * p * (p + 1) / 2
  box_m_result(stat, chi_stat, df, pchisq(chi_stat, df, lower.tail = FALSE),
               df_total, p, k)
}
