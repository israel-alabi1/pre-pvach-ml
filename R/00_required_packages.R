# Required packages for the revised PrePVacH-ML analysis
#
# Recommended first step from the repository root:
#   install.packages("renv")
#   renv::restore()
#
# This script is a convenience fallback. It installs any missing packages
# used by the analysis and by R Markdown rendering.

required_packages <- c(
  "MASS", "readr", "dplyr", "tidyr", "tibble", "forcats",
  "car", "gtsummary", "caret", "pROC", "randomForest",
  "xgboost", "shapviz", "ggplot2", "viridis", "patchwork",
  "binom", "detectseparation", "logistf", "knitr", "rmarkdown"
)

installed <- rownames(installed.packages())
missing <- setdiff(required_packages, installed)

if (length(missing) > 0L) {
  install.packages(missing, repos = "https://cloud.r-project.org")
}

still_missing <- setdiff(required_packages, rownames(installed.packages()))
if (length(still_missing) > 0L) {
  stop(
    "The following required packages could not be installed: ",
    paste(still_missing, collapse = ", ")
  )
}

message("All required analysis and rendering packages are available.")
