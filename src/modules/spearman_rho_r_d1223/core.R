spearman_rho <- function(x, y) {
  rx <- rank(x, ties.method = "average")
  ry <- rank(y, ties.method = "average")
  spear_res(rho = cor(rx, ry), n = length(x))
}
