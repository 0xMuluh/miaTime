install.packages("pak", repos = sprintf("https://r-lib.github.io/p/pak/stable/%s/%s/%s",
    .Platform$pkgType, R.Version()$os, R.Version()$arch))
cat("pak", as.character(packageVersion("pak")), "\n")
print(pak::repo_get()[, c("name", "url")])
soft <- available.packages(repos = BiocManager::repositories()[["BioCsoft"]])
d <- pak::pkg_deps(c("mia", "miaViz", "miaTime"))
b <- d[d$package %in% rownames(soft), ]
cmp <- mapply(utils::compareVersion, b$version, soft[b$package, "Version"])
cat("\npak resolution:", nrow(d), "packages,", nrow(b), "from Bioconductor;",
    sum(cmp < 0), "older than BioCsoft\n")
if (any(cmp < 0)) print(data.frame(package = b$package, pak = b$version,
    bioc = soft[b$package, "Version"], mirror = b$mirror)[cmp < 0, ], row.names = FALSE)
cat("Bioconductor packages by platform:\n"); print(table(b$platform))
