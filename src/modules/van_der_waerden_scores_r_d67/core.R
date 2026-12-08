van_der_waerden_test <- function(values, groups) {
  values <- as.numeric(values)
  n <- length(values)
  if (n != length(groups)) {
    stop("values and groups must have equal length")
  }
  if (n < 3L) {
    stop("need at least three observations")
  }
  if (any(!is.finite(values))) {
    stop("observations must be finite")
  }
  grp <- factor(groups)
  k <- nlevels(grp)
  if (k < 2L) {
    stop("need at least two groups")
  }
  ranks <- rank(values, ties.method = "average")
  scores <- qnorm(ranks / (n + 1))
  total <- sum(scores * scores)
  if (total <= 0) {
    stop("degenerate score variance")
  }
  group_scores <- as.numeric(tapply(scores, grp, sum))
  group_sizes <- as.numeric(table(grp))
  stat <- (n - 1) * sum(group_scores * group_scores / group_sizes) / total
  df <- k - 1L
  vdw_result(stat, df, pchisq(stat, df, lower.tail = FALSE),
             scores, group_scores, group_sizes)
}
