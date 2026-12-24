roc_obj <- function(fpr, tpr, auc) {
  structure(list(fpr = fpr, tpr = tpr, auc = auc), class = "roc_curve")
}

make_module_meta <- function() {
  structure(list(slug = "roc_auc_r_d1224", version = 1L), class = "r_mod_meta")
}
