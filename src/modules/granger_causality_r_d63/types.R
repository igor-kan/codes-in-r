granger_result <- function(statistic, p_value, rss_restricted,
                           rss_unrestricted, df1, df2, n) {
  structure(list(statistic = statistic, p.value = p_value,
                 rss.restricted = rss_restricted,
                 rss.unrestricted = rss_unrestricted,
                 df1 = df1, df2 = df2, n = n),
            class = "granger_causality_fit")
}

make_module_meta <- function() {
  structure(list(slug = "granger_causality_r_d63", version = 1L), class = "r_mod_meta")
}
