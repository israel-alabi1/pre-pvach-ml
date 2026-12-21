# Computational environment

The repository includes `renv.lock`, which records the R version and package dependency graph used in the project environment.

## Recorded system

- **R:** 4.5.2
- **Platform:** `x86_64-pc-linux-gnu`
- **Operating environment:** AIMS Desktop 2024.1
- **Time zone:** Africa/Douala

The lockfile should be treated as the package-environment record. It should be restored and tested with the revised analysis source before claiming a clean, independent reproduction of the accepted manuscript.

## Restore the environment

From the repository root:

```r
install.packages("renv")
renv::restore()
```

The analysis uses packages including MASS, readr, dplyr, tidyr, tibble, forcats, car, gtsummary, caret, pROC, randomForest, xgboost, shapviz, ggplot2, viridis, patchwork, binom, detectseparation and logistf. The exact dependency versions are recorded in `renv.lock`.

## Verification status

The environment information and lockfile were present in the repository before this publication-preparation pass. A clean restore and complete rerun of the revised analysis remain to be confirmed after these source and documentation updates.
