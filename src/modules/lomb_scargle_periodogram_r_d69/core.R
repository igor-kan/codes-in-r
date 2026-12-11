lomb_scargle_periodogram <- function(t, y, freqs) {
  t <- as.numeric(t)
  y <- as.numeric(y)
  freqs <- as.numeric(freqs)
  n <- length(t)
  if (n != length(y)) {
    stop("t and y must have equal length")
  }
  if (n < 3L) {
    stop("need at least three observations")
  }
  if (any(!is.finite(t)) || any(!is.finite(y))) {
    stop("observations must be finite")
  }
  if (length(freqs) < 1L) {
    stop("need at least one frequency")
  }
  if (any(!is.finite(freqs)) || any(freqs <= 0)) {
    stop("frequencies must be positive")
  }
  yc <- y - mean(y)
  s2 <- sum(yc * yc) / n
  if (s2 <= 0) {
    stop("values must not be constant")
  }
  powers <- numeric(length(freqs))
  for (k in seq_along(freqs)) {
    w <- 2 * pi * freqs[k]
    wt <- w * t
    tau <- atan2(sum(sin(2 * wt)), sum(cos(2 * wt))) / (2 * w)
    phase <- wt - w * tau
    ct <- cos(phase)
    st <- sin(phase)
    denc <- sum(ct * ct)
    dens <- sum(st * st)
    pc <- if (denc > 1e-12) (sum(yc * ct)^2) / denc else 0.0
    ps <- if (dens > 1e-12) (sum(yc * st)^2) / dens else 0.0
    powers[k] <- (pc + ps) / (2 * s2)
  }
  idx <- which.max(powers)
  lomb_result(freqs[idx], powers[idx], freqs, powers, n)
}
