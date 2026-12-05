f <- tools:::.check_package_data_namespace_loads
cat("getOption('repos') in the container:\n"); print(getOption("repos"))
cat("\nNamespace loads in miaTime data:\n")
for (x in Sys.glob("miaTime/data/*.rda")) cat(" ", basename(x), ":", paste(tools:::namespace_loads_from_file_load(x), collapse = " "), "\n")
cat("\nCheck with default repos:\n"); print(f("miaTime"))
options(repos = BiocManager::repositories())
cat("\nCheck with BiocManager::repositories():\n"); print(f("miaTime"))
