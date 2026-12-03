popcount_bits <- function(mask) {
  mask <- as.integer(mask)
  count <- 0L
  while (mask > 0L) {
    count <- count + bitwAnd(mask, 1L)
    mask <- bitwShiftR(mask, 1L)
  }
  as.integer(count)
}

shapley_values <- function(value_fn, n) {
  if (!is.function(value_fn)) {
    stop("value_fn must be a function")
  }
  n <- as.integer(n)
  if (length(n) != 1L || is.na(n) || n < 1L || n > 15L) {
    stop("player count must lie between one and fifteen")
  }
  total <- bitwShiftL(1L, n)
  v <- numeric(total)
  for (mask in 0L:(total - 1L)) {
    val <- value_fn(mask)
    if (length(val) != 1L || !is.finite(val)) {
      stop("characteristic function must return one finite value")
    }
    v[mask + 1L] <- as.numeric(val)
  }
  phi <- numeric(n)
  for (i in seq_len(n)) {
    bit <- bitwShiftL(1L, i - 1L)
    acc <- 0.0
    for (mask in 0L:(total - 1L)) {
      if (bitwAnd(mask, bit) != 0L) {
        next
      }
      s <- popcount_bits(mask)
      w <- factorial(s) * factorial(n - s - 1L) / factorial(n)
      acc <- acc + w * (v[bitwOr(mask, bit) + 1L] - v[mask + 1L])
    }
    phi[i] <- acc
  }
  shapley_result(phi, n)
}
