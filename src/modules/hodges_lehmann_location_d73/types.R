hl_result <- function(location, n, pairs) {
  structure(list(location = as.numeric(location), n = as.integer(n),
                 pairs = as.integer(pairs)), class = "hodges_lehmann_fit")
}

make_module_meta <- function() {
  structure(list(slug = "hodges_lehmann_location_d73", version = 1L), class = "r_mod_meta")
}
