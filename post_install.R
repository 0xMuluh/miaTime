soft <- available.packages(repos = BiocManager::repositories()[["BioCsoft"]])
ip <- installed.packages()
ip <- ip[!duplicated(rownames(ip)), ]
b <- intersect(rownames(ip), rownames(soft))
cmp <- mapply(utils::compareVersion, ip[b, "Version"], soft[b, "Version"])
cat("Installed Bioconductor packages:", length(b), "| older than BioCsoft:", sum(cmp < 0), "\n")
if (any(cmp < 0)) print(cbind(installed = ip[b[cmp < 0], "Version"], bioc = soft[b[cmp < 0], "Version"]))
for (p in c("mia", "miaViz", "miaTime")) {
    suppressPackageStartupMessages(library(p, character.only = TRUE))
    cat("loaded", p, as.character(packageVersion(p)), "\n")
}
