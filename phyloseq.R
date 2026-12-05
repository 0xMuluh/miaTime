suppressPackageStartupMessages(library(phyloseq))
cat(R.version.string, "| phyloseq", as.character(packageVersion("phyloseq")), "\n")
data(esophagus)
cat("class of the column apply() passes to FUN:",
    unique(apply(otu_table(esophagus), 2, function(x) class(x)[1])), "\n")
set.seed(1)
r <- tryCatch(rarefy_even_depth(esophagus, replace = FALSE, verbose = FALSE),
    error = function(e) paste("ERROR:", conditionMessage(e)))
print(r)
