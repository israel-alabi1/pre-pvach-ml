# Reproducibility notes

## Analysis source

The authoritative revised workflow is [`../R/01_replication_analysis.Rmd`](../R/01_replication_analysis.Rmd). It is the end-to-end analysis for the accepted manuscript. The earlier pre-review analysis is retained in the repository's Git history and should not be treated as the final manuscript workflow.

## Data requirements

The participant-level dataset is not public. An authorised local copy is required at `data/HPV_vaccine_hesitancy.csv`. See [`../data/README.md`](../data/README.md).

The R Markdown source checks the expected complete-case cohort size and outcome counts (1,156 total; 615 non-hesitant and 541 hesitant). These checks support consistency of the local analysis input; they do not grant or replace data-access authorisation.

## Validation design

The main and supplementary analyses are run independently:

- main analysis: 26 predictors;
- supplementary analysis: 19 predictors, excluding selected contemporaneous attitude, confidence, trust and social-norm items.

The modelling workflow uses logistic regression, random forest and XGBoost. The outer validation uses 5-fold stratified cross-validation repeated 3 times. Within each outer training set, a shared stratified 5-fold inner partition is used for tuning and Youden threshold selection. Outer test folds are not used for tuning, threshold selection or preprocessing.

Uncertainty is assessed using a 500-replicate full-pipeline refit bootstrap. The script also reports calibration, decision-curve, SHAP and exploratory subgroup analyses. Consult the R Markdown source for implementation details and qualifications.

## Randomness and caching

The analysis sets explicit random seeds for stochastic procedures. Nested-CV results and bootstrap replicates are cached under `revision_outputs/` to support resumable execution.

Set `force_rerun <- TRUE` in the configuration chunk to ignore cached nested-CV results and refit. The full workflow is computationally intensive.

## Local outputs and data protection

`revision_outputs/` contains generated files, including participant-level predictions, row-level SHAP values and cached model objects. It is excluded from version control. Do not publish this directory or any of its contents without a separate privacy and data-governance review.

The revised source no longer exports the complete-case participant dataset as a CSV.

## Computational environment

The project uses R and `renv`. Restore the recorded package environment from the repository root:

```r
install.packages("renv")
renv::restore()
```

The lockfile records R 4.5.2 and the package dependency graph. See [`environment.md`](environment.md).

## Remaining verification

The project author has confirmed that the revised analysis corresponds to the accepted manuscript. A final line-by-line and numerical comparison against the accepted manuscript and its supplementary materials remains a release check once those documents are available in the working session.

A clean rerun of the revised source after the small repository-preparation edits should also be completed before describing the repository as independently reproduced from a clean environment.
