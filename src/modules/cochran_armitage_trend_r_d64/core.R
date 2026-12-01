cochran_armitage <- function(successes, totals, scores = NULL) {
  successes <- as.numeric(successes)
  totals <- as.numeric(totals)
  k <- length(successes)
  if (k < 2L) {
    stop("need at least two ordered groups")
  }
  if (length(totals) != k) {
    stop("success and total vectors must have equal length")
  }
  if (any(!is.finite(successes)) || any(!is.finite(totals))) {
    stop("group counts must be finite")
  }
  if (any(totals <= 0)) {
    stop("group totals must be positive")
  }
  if (any(successes < 0) || any(successes > totals)) {
    stop("success counts must lie between zero and the group total")
  }
  if (is.null(scores)) {
    scores <- seq_len(k)
  }
  scores <- as.numeric(scores)
  if (length(scores) != k || any(!is.finite(scores))) {
    stop("scores must be finite and match the group count")
  }
  total_n <- sum(totals)
  total_x <- sum(successes)
  phat <- total_x / total_n
  if (phat <= 0 || phat >= 1) {
    stop("need at least one success and one failure")
  }
  score_mean <- sum(totals * scores) / total_n
  numerator <- sum((scores - score_mean) * successes)
  score_variance <- sum(totals * (scores - score_mean)^2)
  denominator <- sqrt(phat * (1.0 - phat) * score_variance)
  if (denominator <= 0) {
    stop("degenerate score variance")
  }
  z <- numerator / denominator
  stat <- z * z
  p_value <- 2.0 * pnorm(-abs(z))
  cochran_armitage_result(as.numeric(stat), as.numeric(p_value), as.numeric(z))
}
