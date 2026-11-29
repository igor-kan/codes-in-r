kaplan_meier <- function(time, event) {
  if (!is.numeric(time) || !is.numeric(event)) {
    stop("time and event must be numeric")
  }
  if (length(time) != length(event)) {
    stop("time and event must have equal length")
  }
  n <- length(time)
  if (n == 0L) {
    stop("empty sample")
  }
  if (any(!is.finite(time)) || any(time < 0)) {
    stop("times must be finite and non-negative")
  }
  ord <- order(time)
  t <- time[ord]
  e <- as.integer(event[ord] != 0)
  ut <- sort(unique(t))
  surv <- numeric(length(ut))
  se <- numeric(length(ut))
  s <- 1.0
  vsum <- 0.0
  for (k in seq_along(ut)) {
    at_risk <- sum(t >= ut[k])
    d <- sum(t == ut[k] & e == 1L)
    if (d > 0L) {
      s <- s * (1.0 - d / at_risk)
      if (at_risk > d) {
        vsum <- vsum + d / (at_risk * (at_risk - d))
      } else {
        vsum <- Inf
      }
    }
    surv[k] <- s
    se[k] <- if (is.finite(vsum)) s * sqrt(vsum) else 0.0
  }
  med <- NA_real_
  below <- which(surv <= 0.5)
  if (length(below) > 0L) {
    med <- ut[below[1]]
  }
  km_result(ut, surv, se, med)
}
