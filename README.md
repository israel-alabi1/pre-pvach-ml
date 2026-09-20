# PrePVacH-ML

**Reproducible code for the manuscript:**

> **Predicting parental Human papillomavirus vaccine hesitancy: development and internal validation of machine learning models**

**PrePVacH** stands for **Predicting Parental Vaccine Hesitancy**. The repository name `pre-pvach-ml` is a concise identifier for the machine-learning analysis underlying the manuscript.

This repository is intentionally distinct from the MSc thesis project. The **manuscript title above is the canonical publication reference** for this repository.

## What this repository contains

The repository contains the R code used for the manuscript's predictive-modelling analysis, including:

- data preparation and cleaning;
- complete-case analysis;
- stratified training/test splitting;
- training-set variable screening;
- grouped LASSO feature selection;
- logistic regression;
- random forest;
- XGBoost;
- cross-validation and threshold selection;
- held-out test-set evaluation;
- discrimination and classification metrics;
- logistic-regression odds ratios;
- SHAP-based model interpretation;
- ROC comparison using pairwise DeLong tests;
- Brier scores;
- calibration intercepts and slopes;
- reliability diagrams; and
- selected subgroup performance analyses.

## Validated analysis

The supplied knitted analysis output was checked against the manuscript-facing results before this repository was prepared.

### Held-out test-set performance

| Model | AUC (95% CI) | Accuracy | Sensitivity | Specificity | F1-score | Brier score |
|---|---:|---:|---:|---:|---:|---:|
| Logistic Regression | 0.869 (0.824–0.914) | 0.771 | 0.731 | 0.805 | 0.749 | 0.1435 |
| Random Forest | 0.841 (0.789–0.893) | 0.775 | 0.713 | 0.829 | 0.748 | 0.1627 |
| XGBoost | 0.870 (0.825–0.915) | 0.766 | 0.722 | 0.805 | 0.743 | 0.1482 |

The held-out test set contains 231 observations, with 46.8% classified as hesitant.

### Calibration

| Model | Calibration intercept | Calibration slope |
|---|---:|---:|
| Logistic Regression | −0.124 (−0.458 to 0.211) | 1.124 (0.820 to 1.427) |
| Random Forest | −0.062 (−0.356 to 0.232) | 1.460 (1.084 to 1.837) |
| XGBoost | −0.089 (−0.397 to 0.218) | 1.438 (1.071 to 1.805) |

### Pairwise DeLong comparisons

| Comparison | P value |
|---|---:|
| Logistic Regression vs Random Forest | 0.0528 |
| Logistic Regression vs XGBoost | 0.9650 |
| Random Forest vs XGBoost | 0.0156 |

These values are reproduced from the supplied knitted analysis output and are documented here as validation records, not as an independent re-analysis.

## Data

The participant-level dataset is **not included in this public repository**.

The analysis expects an authorised local copy at:

```text
data/HPV_vaccine_hesitancy.csv
```

The dataset should not be uploaded to GitHub unless the relevant ethical, institutional, consent, and data-governance arrangements explicitly permit public release.

The supplied analysis output package contained the participant-level CSV used to generate the results. **That file has deliberately been excluded from this public repository.** The rendered analysis output has also not been included because it contains data-derived output that should be reviewed before public release.

See [`data/README.md`](data/README.md).

## Repository structure

```text
pre-pvach-ml/
├── README.md
├── LICENSE
├── CITATION.cff
├── .gitignore
│
├── R/
│   ├── 00_required_packages.R
│   └── 01_replication_analysis.Rmd
│
├── data/
│   └── README.md
│
├── figures/
│   └── README.md
│
├── results/
│   └── README.md
│
├── supplementary/
│   └── README.md
│
└── docs/
    ├── final_validation.md
    ├── reproducibility.md
    └── environment.md
    └── repository_checklist.md
```

## Reproducing the analysis

### 1. Clone the repository

```bash
git clone https://github.com/israel-alabi1/pre-pvach-ml.git
cd pre-pvach-ml
```

### 2. Obtain authorised data

Place:

```text
HPV_vaccine_hesitancy.csv
```

in:

```text
data/
```

Do not commit the file.

### 3. Install the R dependencies

See [`R/00_required_packages.R`](R/00_required_packages.R).

The final repository includes [`renv.lock`](renv.lock), generated from the validated analysis environment. The complete analysis was successfully rerun after the lockfile was generated, providing the final reproducibility check.

### 4. Run the analysis

Open:

```text
R/01_replication_analysis.Rmd
```

in RStudio and knit the document.

The code contains fixed seeds for the principal stochastic procedures.

## Important modelling details

The validated output documents:

- 80/20 stratified train/test splitting;
- grouped LASSO feature selection;
- logistic-regression modelling;
- random forest with 500 trees and **mtry = 6 selected by cross-validation**;
- XGBoost with the validated hyperparameter settings in the analysis code;
- threshold selection using Youden's J on cross-validated training predictions;
- final evaluation on the held-out test set.

The random-forest `mtry = 6` value above reflects the supplied validated output and supersedes any earlier description of `mtry = 4`.

## Reproducibility and data leakage

The analysis separates model development from final held-out evaluation. Training-set procedures are performed before evaluation on the test set. Researchers modifying the code should preserve this separation to avoid information leakage.

See [`docs/reproducibility.md`](docs/reproducibility.md).

## Citation

If you use this repository, please cite the associated manuscript and this software repository where appropriate.

See [`CITATION.cff`](CITATION.cff) for machine-readable citation metadata.

## Authors

Israel Oluwamayomikun Alabi,
Daniel Biftu Bekalo,
Christiana Kartsonaki,
Valerie Ndip Agbor

## Licence

The code is released under the MIT License. The licence applies to the original code in this repository and does not grant rights to the underlying participant-level research data.
