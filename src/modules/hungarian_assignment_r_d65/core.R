hungarian_assignment <- function(cost) {
  cost <- as.matrix(cost)
  if (!is.numeric(cost)) {
    stop("cost must be numeric")
  }
  n <- nrow(cost)
  m <- ncol(cost)
  if (n != m) {
    stop("cost matrix must be square")
  }
  if (n < 1L) {
    stop("cost matrix must be non-empty")
  }
  if (any(!is.finite(cost))) {
    stop("cost entries must be finite")
  }
  u <- numeric(n + 1L)
  v <- numeric(m + 1L)
  p <- integer(m + 1L)
  way <- integer(m + 1L)
  for (i in seq_len(n)) {
    p[1L] <- i
    j0 <- 0L
    minv <- rep(Inf, m + 1L)
    used <- rep(FALSE, m + 1L)
    repeat {
      used[j0 + 1L] <- TRUE
      i0 <- p[j0 + 1L]
      delta <- Inf
      j1 <- 0L
      for (j in seq_len(m)) {
        if (!used[j + 1L]) {
          cur <- cost[i0, j] - u[i0 + 1L] - v[j + 1L]
          if (cur < minv[j + 1L]) {
            minv[j + 1L] <- cur
            way[j + 1L] <- j0
          }
          if (minv[j + 1L] < delta) {
            delta <- minv[j + 1L]
            j1 <- j
          }
        }
      }
      for (j in 0:m) {
        if (used[j + 1L]) {
          u[p[j + 1L] + 1L] <- u[p[j + 1L] + 1L] + delta
          v[j + 1L] <- v[j + 1L] - delta
        } else {
          minv[j + 1L] <- minv[j + 1L] - delta
        }
      }
      j0 <- j1
      if (p[j0 + 1L] == 0L) {
        break
      }
    }
    repeat {
      j1 <- way[j0 + 1L]
      p[j0 + 1L] <- p[j1 + 1L]
      j0 <- j1
      if (j0 == 0L) {
        break
      }
    }
  }
  assignment <- integer(n)
  total <- 0.0
  for (j in seq_len(m)) {
    r <- p[j + 1L]
    if (r != 0L) {
      assignment[r] <- j
      total <- total + cost[r, j]
    }
  }
  hungarian_result(assignment, total, n)
}
