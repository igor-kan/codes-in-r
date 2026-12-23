welford_online_r_d1223_stop <- function(kind, msg) {
  stop(sprintf("[welford_online_r_d1223:%s] %s", kind, msg), call. = FALSE)
}
