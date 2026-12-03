hungarian_result <- function(assignment, total_cost, n) {
  structure(list(assignment = as.integer(assignment),
                 total_cost = as.numeric(total_cost), n = as.integer(n)),
            class = "hungarian_fit")
}

make_module_meta <- function() {
  structure(list(slug = "hungarian_assignment_r_d65", version = 1L), class = "r_mod_meta")
}
