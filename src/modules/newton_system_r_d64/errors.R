newton_system_r_d64_stop <- function(kind, msg) {
  stop(sprintf("[newton_system_r_d64:%s] %s", kind, msg), call. = FALSE)
}
