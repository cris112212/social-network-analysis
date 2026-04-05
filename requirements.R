# Copyright (c) 2026 cris112212. MIT License — see LICENSE.
# R package dependencies for Social Network Analysis
# Install with: Rscript requirements.R

packages <- c("igraph")

for (pkg in packages) {
  if (!require(pkg, character.only = TRUE, quietly = TRUE)) {
    install.packages(pkg, repos = "https://cloud.r-project.org")
    library(pkg, character.only = TRUE)
  }
}

cat("All R dependencies installed successfully.\n")
