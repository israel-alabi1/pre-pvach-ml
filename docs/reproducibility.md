# Reproducibility notes

## Data

The participant-level dataset is not public. An authorised local copy is required. The public repository intentionally excludes participant-level data and rendered analysis output.

## Randomness

The analysis uses fixed seeds for stochastic procedures, including train/test splitting and model-development procedures documented in the R Markdown.

## Train/test separation

The modelling workflow separates model development from final held-out evaluation. Training-set procedures should not be moved ahead of the train/test split when modifying the analysis.

## Environment

The final validated environment is recorded in [`../renv.lock`](../renv.lock). The analysis was successfully rerun after the lockfile was generated. The recorded R version is 4.5.2, running under AIMS Desktop 2024.1 on `x86_64-pc-linux-gnu`.

To reconstruct the project environment, install `renv`, open the repository as the working directory, and run:

```r
install.packages("renv")
renv::restore()
```

The lockfile records the project package dependency graph and package versions. The original analysis environment details are summarised in [`environment.md`](environment.md).

## Final release validation

The following checks were completed before finalising this repository:

1. The analysis source was reviewed against the validated analysis output.
2. The reported performance metrics and calibration results were checked against the supplied knitted output.
3. The random-forest tuning record was corrected to **mtry = 6**, as shown in the validated output.
4. The computational environment was recorded, including R 4.5.2 and package versions.
5. `renv.lock` was generated from the analysis environment.
6. The complete analysis was successfully rerun after generating the lockfile.
7. Participant-level data and generated rendered output were excluded from the public repository.
8. The repository contents were reviewed for inclusion of the reproducibility materials and exclusion of restricted data.
