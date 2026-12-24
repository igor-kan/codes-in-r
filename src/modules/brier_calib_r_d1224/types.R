brier_obj <- function(brier, log_loss) {
  structure(list(brier = brier, log_loss = log_loss), class = "brier_eval")
}

make_module_meta <- function() {
  structure(list(slug = "brier_calib_r_d1224", version = 1L), class = "r_mod_meta")
}
