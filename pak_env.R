install.packages("pak", repos = sprintf("https://r-lib.github.io/p/pak/stable/%s/%s/%s",
    .Platform$pkgType, R.Version()$os, R.Version()$arch), quiet = TRUE)
cat("R_BIOC_VERSION =", Sys.getenv("R_BIOC_VERSION"), "\n")
print(pak::repo_get()[, c("name", "url")])
soft <- available.packages(repos = "https://bioconductor.org/packages/3.25/bioc")
d <- pak::pkg_deps(c("mia", "miaViz", "miaTime"))
b <- d[d$package %in% rownames(soft), ]
cmp <- mapply(utils::compareVersion, b$version, soft[b$package, "Version"])
cat("pak resolution:", nrow(b), "Bioconductor packages;", sum(cmp < 0), "older than 3.25 BioCsoft\n")
print(table(b$platform))
print(b[b$package %in% c("mia", "miaViz", "miaTime"), c("package", "version")])
