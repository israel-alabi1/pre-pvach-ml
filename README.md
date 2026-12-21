# PrePVacH-ML

**Reproducible R analysis code** for the study:

*Classifying Parental HPV Vaccine Hesitancy Using Machine Learning: Model Development and Internal Validation in Buea, Cameroon.*

The associated original research article was accepted by **BMJ Health & Care Informatics** in December 2026. Final journal citation details and DOI will be added when available.

## Study overview

The study uses cross-sectional survey data collected among parents/guardians of children aged 9–18 years in Buea Health District, Cameroon, between August 2023 and March 2024.

The final complete-case analysis cohort contains 1,156 observations: 615 classified as non-hesitant and 541 classified as hesitant. The outcome is parental HPV vaccine hesitancy.

This is a **classification and internal-validation study using cross-sectional data**. It should not be interpreted as prospective prediction, evidence of causality, or evidence that the models are ready for deployment.

## Analysis workflow

The revised end-to-end workflow is implemented in `R/01_replication_analysis.Rmd`.

It includes:

- data audit, cleaning, recoding and predictor-set construction;
- a main analysis using 26 predictors and a supplementary analysis using 19 predictors;
- logistic regression, random forest and XGBoost;
- repeated nested cross-validation with 5 outer folds and 3 repeats;
- a shared 5-fold inner cross-validation procedure for model tuning and Youden threshold selection;
- a 500-replicate full-pipeline refit bootstrap for uncertainty estimation;
- discrimination, calibration and decision-curve analyses;
- SHAP-based interpretation;
- exploratory subgroup performance assessments; and
- logistic-regression odds ratios with a Firth-penalised sensitivity analysis.

The supplementary 19-predictor analysis excludes selected contemporaneous attitude, confidence, trust and social-norm items. The two predictor-set analyses are run independently.

## Repository structure

```text
pre-pvach-ml/
├── R/
│   ├── 00_required_packages.R
│   └── 01_replication_analysis.Rmd
├── data/
│   └── README.md
├── docs/
│   ├── environment.md
│   ├── final_validation.md
│   └── reproducibility.md
├── figures/
│   └── README.md
├── results/
│   └── README.md
├── supplementary/
│   └── README.md
├── CITATION.cff
├── LICENSE
├── README.md
└── renv.lock
```

## Data access and confidentiality

**The participant-level dataset is not included.** The public repository contains analysis code and documentation only.

To run the analysis, a researcher must have authorised access to the study dataset and place a local copy at:

```text
data/HPV_vaccine_hesitancy.csv
```

Do not commit the source dataset, complete-case analysis data, participant-level predictions, row-level SHAP values, cached model objects, or other restricted or potentially linkable records.

The analysis creates local files under `revision_outputs/`. This directory contains intermediate files and participant-level outputs required by parts of the workflow. It is excluded from version control and must remain local. Review all generated files before sharing anything outside the research team.

See [`data/README.md`](data/README.md) for further information.

## Reproducibility

The project uses R and `renv`. The dependency lockfile is `renv.lock`.

From the repository root:

```r
install.packages("renv")
renv::restore()
```

Then open `R/01_replication_analysis.Rmd` in RStudio and knit it. The analysis expects the authorised dataset at the path described above. The nested cross-validation and refit bootstrap are computationally intensive; cached results are used to avoid unnecessary repeated fitting.

For further details, see:

- [`docs/reproducibility.md`](docs/reproducibility.md)
- [`docs/environment.md`](docs/environment.md)
- [`docs/final_validation.md`](docs/final_validation.md)

## Interpretation and limitations

- The data are cross-sectional; the analysis does not establish temporal prediction or causal effects.
- Internal validation does not establish external validity or transportability.
- Subgroup analyses are exploratory and should be interpreted cautiously, particularly where subgroup sample sizes are small.
- No clinical or public-health deployment claim is made.
- Further external validation and evaluation in relevant target populations would be required before considering operational use.

## Citation

If you use this repository, please cite the associated article and acknowledge the code repository. Citation metadata are maintained in [`CITATION.cff`](CITATION.cff).

**Article:** Alabi IO, Bekalo DB, Kartsonaki C, Agbor VN. *Classifying Parental HPV Vaccine Hesitancy Using Machine Learning: Model Development and Internal Validation in Buea, Cameroon.* BMJ Health & Care Informatics. Accepted December 2026.

The final volume, issue, article number and DOI will be added when assigned.

## License

The code is distributed under the MIT License. See [`LICENSE`](LICENSE).

## Acknowledgements

We acknowledge the study participants and the teams involved in the underlying community-based survey in Buea, Cameroon, as well as the academic supervisors and collaborators who contributed to the research.
