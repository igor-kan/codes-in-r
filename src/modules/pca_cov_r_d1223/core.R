fit_pca_cov <- function(X) {
  Xc <- scale(as.matrix(X), center = TRUE, scale = FALSE)
  eig <- eigen(cov(Xc), symmetric = TRUE)
  vals <- pmax(eig$values, 0.0)
  pca_obj(sdev = sqrt(vals), prop_var = vals / sum(vals), loadings = eig$vectors)
}
