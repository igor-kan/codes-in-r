holt_fit <- function(level, trend, forecast_1) {
  structure(list(level = level, trend = trend, forecast_1 = forecast_1), class = "holt_ts")
}

make_module_meta <- function() {
  structure(list(slug = "holt_linear_r_d1224", version = 1L), class = "r_mod_meta")
}
