brier_evaluate <- function(probs, outcomes) {
  p <- pmin(pmax(as.numeric(probs), 1e-12), 1.0 - 1e-12)
  y <- as.numeric(outcomes)
  br <- mean((p - y)^2)
  ll <- -mean(y * log(p) + (1.0 - y) * log(1.0 - p))
  brier_obj(brier = br, log_loss = ll)
}
