lomb_result <- function(best_freq, peak_power, frequencies, powers, n) {
  structure(list(best_freq = as.numeric(best_freq), peak_power = as.numeric(peak_power),
                 frequencies = as.numeric(frequencies), powers = as.numeric(powers),
                 n = as.integer(n)),
            class = "lomb_fit")
}

make_module_meta <- function() {
  structure(list(slug = "lomb_scargle_periodogram_r_d69", version = 1L), class = "r_mod_meta")
}
