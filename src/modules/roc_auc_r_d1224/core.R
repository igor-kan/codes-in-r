compute_roc_auc <- function(scores, labels) {
  ord <- order(scores, decreasing = TRUE)
  y <- as.numeric(labels)[ord]
  tpr <- c(0.0, cumsum(y) / sum(y))
  fpr <- c(0.0, cumsum(1.0 - y) / sum(1.0 - y))
  auc <- sum(diff(fpr) * (tpr[-1] + tpr[-length(tpr)]) * 0.5)
  roc_obj(fpr = fpr, tpr = tpr, auc = auc)
}
