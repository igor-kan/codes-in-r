ewma_vol_r_d1223_stop <- function(kind, msg) {
  stop(sprintf("[ewma_vol_r_d1223:%s] %s", kind, msg), call. = FALSE)
}
