fisher_z_confidence <- function(x, y, conf.level = 0.95) {
  x <- as.numeric(x)
  y <- as.numeric(y)
  n <- length(x)
  if (n != length(y)) {
    stop("x and y must have equal length")
  }
  if (n < 4L) {
    stop("need at least four paired observations")
  }
  if (any(!is.finite(x)) || any(!is.finite(y))) {
    stop("observations must be finite")
  }
  if (sd(x) <= 0 || sd(y) <= 0) {
    stop("both variables must vary")
  }
  if (length(conf.level) != 1L || !is.finite(conf.level) ||
      conf.level <= 0 || conf.level >= 1) {
    stop("conf.level must lie strictly between zero and one")
  }
  r <- cor(x, y)
  rc <- max(min(r, 1 - 1e-15), -(1 - 1e-15))
  z <- atanh(rc)
  se <- 1 / sqrt(n - 3)
  crit <- qnorm(1 - (1 - conf.level) / 2)
  z_low <- z - crit * se
  z_high <- z + crit * se
  z_stat <- z / se
  fisher_z_result(r, z, se, tanh(z_low), tanh(z_high), z_stat,
                  2 * pnorm(-abs(z_stat)), n)
}
