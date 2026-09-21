# PrePVacH-ML

### Predicting parental Human papillomavirus vaccine hesitancy: development and internal validation of machine learning models

**PrePVacH-ML** (**Predicting Parental Vaccine Hesitancy**) contains the reproducible analysis code, validation documentation, and computational environment for a study developing and internally validating machine learning models for parental human papillomavirus (HPV) vaccine hesitancy in Buea, Cameroon.

The study compares **logistic regression, random forest, and XGBoost** using community-based survey data and incorporates grouped feature selection, model calibration, and SHAP-based interpretation.

> **Manuscript:** *Predicting parental Human papillomavirus vaccine hesitancy: development and internal validation of machine learning models*

---

## Overview

Human papillomavirus vaccination is an important component of cervical cancer prevention. However, parental vaccine hesitancy can limit uptake, particularly where access to reliable vaccine information and trust in health authorities may influence vaccination decisions.

This study investigates whether routinely collected demographic, behavioural, informational, and attitudinal survey variables can be used to predict parental HPV vaccine hesitancy.

The analysis uses data from parents of children aged **9–18 years** in the **Buea Health District (BHD), Cameroon**.

### Study design

- **Setting:** Buea Health District, Cameroon
- **Study population:** Parents of children aged 9–18 years
- **Data collection:** August 2023 – March 2024
- **Original sample:** 1,187 participants
- **Final complete-case sample:** 1,156 participants
- **Outcome:** Parental HPV vaccine hesitancy
- **Model development/evaluation:** Stratified 80/20 train-test split
- **Held-out test set:** 231 participants

The final analysis included **615 non-hesitant** and **541 hesitant** participants.

---

## Modelling framework

The analysis follows a reproducible modelling workflow comprising data preprocessing, grouped feature selection, model development, internal validation, calibration assessment, and model interpretation.

### Models

1. **Logistic regression**
   - Group LASSO feature selection was applied before model fitting.
   - Categorical predictors were treated as grouped variables during feature selection.

2. **Random forest**
   - Ensemble tree-based model.
   - Final validated configuration used `ntree = 500` and **`mtry = 6`**.

3. **XGBoost**
   - Gradient-boosted tree model.
   - Key model parameters included:
     - `eta = 0.05`
     - `max_depth = 4`
     - `min_child_weight = 5`

### Model evaluation

Models were evaluated on the held-out test set using:

- Area under the receiver operating characteristic curve (AUC-ROC)
- Accuracy
- Sensitivity
- Specificity
- F1-score
- Brier score
- Calibration intercept
- Calibration slope

Pairwise AUC comparisons were performed using the **DeLong test**.

### Model interpretation

Model interpretation included **SHAP (SHapley Additive exPlanations)** analyses to examine the contribution of predictors to individual and overall model predictions.

---

## Model performance

Performance estimates below are based on the held-out test set.

| Model | AUC (95% CI) | Accuracy | Sensitivity | Specificity | F1-score | Brier score |
|---|---:|---:|---:|---:|---:|---:|
| Logistic regression | 0.869 (0.824–0.914) | 0.771 | 0.732 | 0.805 | 0.749 | 0.1435 |
| Random forest | 0.841 (0.789–0.893) | 0.775 | 0.713 | 0.829 | 0.748 | 0.1627 |
| XGBoost | 0.870 (0.825–0.915) | 0.766 | 0.722 | 0.805 | 0.743 | 0.1482 |

### Calibration

| Model | Calibration intercept | Calibration slope |
|---|---:|---:|
| Logistic regression | -0.124 | 1.124 |
| Random forest | -0.062 | 1.460 |
| XGBoost | -0.089 | 1.438 |

### Pairwise AUC comparisons

| Comparison | DeLong p-value |
|---|---:|
| Logistic regression vs random forest | 0.0528 |
| Logistic regression vs XGBoost | 0.9650 |
| Random forest vs XGBoost | 0.0156 |

These estimates describe **internal validation performance** on the held-out test set and should not be interpreted as evidence of external validity in other populations or settings.

---

## Repository structure

```text
pre-pvach-ml/
├── R/
│   ├── 00_required_packages.R
│   └── 01_replication_analysis.Rmd
├── data/
│   └── README.md
├── figures/
│   └── README.md
├── results/
│   └── README.md
├── supplementary/
│   └── README.md
├── docs/
│   ├── environment.md
│   ├── final_validation.md
│   └── reproducibility.md
├── CITATION.cff
├── LICENSE
├── README.md
└── renv.lock
```

### Key files

| File | Description |
|---|---|
| `R/01_replication_analysis.Rmd` | Main reproducible analysis workflow |
| `R/00_required_packages.R` | Required R packages |
| `renv.lock` | Locked computational environment |
| `docs/environment.md` | Computational environment and package information |
| `docs/final_validation.md` | Final validation record and reported model results |
| `docs/reproducibility.md` | Reproducibility guidance |
| `CITATION.cff` | Citation metadata |
| `data/README.md` | Data availability and access information |

---

## Reproducibility

The analysis was developed in **R** and the computational environment is recorded using [`renv`](https://rstudio.github.io/renv/).

The repository includes:

- R version information
- Exact package versions
- `renv.lock`
- Reproducibility documentation
- The complete analysis workflow

The analysis was successfully rerun after generation of the lockfile to verify the reproducibility setup.

To recreate the package environment, use:

```r
renv::restore()
```

The analysis workflow is provided in:

```text
R/01_replication_analysis.Rmd
```

---

## Data availability

The participant-level dataset is **not included in this public repository**.

This is intentional because the underlying survey data contain participant-level information and are subject to data-access and confidentiality considerations.

The repository therefore provides the analysis code and documentation without publicly distributing the underlying participant-level data.

For information regarding data access, please refer to the associated manuscript and the `data/README.md` file.

---

## Important scope and limitations

This repository contains code and documentation for the development and **internal validation** of predictive models.

The models were developed using cross-sectional survey data from the Buea Health District. Consequently:

- The analysis does not establish causal relationships.
- Predictive performance may differ in other populations or geographical settings.
- External validation is required before assessing transportability to other regions or populations.
- Model predictions should support, rather than replace, clinical or public-health judgement.

---

## Research outputs

The repository supports the associated manuscript:

> **Predicting parental Human papillomavirus vaccine hesitancy: development and internal validation of machine learning models**

The manuscript follows the **TRIPOD+AI** reporting framework and reports discrimination, calibration, model interpretation, and internal validation.

---

## Citation

If you use this repository or its analytical code, please cite the associated study.

Citation metadata are provided in [`CITATION.cff`](CITATION.cff).

```text
Alabi I.O., Bekalo D.B., Kartsonaki C., Agbor V.N.
Predicting parental Human papillomavirus vaccine hesitancy:
development and internal validation of machine learning models.
```

---

## License

The code in this repository is released under the **MIT License**.

See [`LICENSE`](LICENSE) for details.

---

## Author

**Israel Oluwamayomikun Alabi**

MSc Data Science, African Institute for Mathematical Sciences (AIMS), Cameroon

- GitHub: [israel-alabi1](https://github.com/israel-alabi1)
- ORCID: [0009-0008-1627-4942](https://orcid.org/0009-0008-1627-4942)

---

## Acknowledgements

The study was conducted with academic supervision and collaboration from **Christiana Kartsonaki, Valirie Ndip Agbor, and Daniel Biftu Bekalo**.

The authors acknowledge the participants and the teams involved in the underlying community-based survey in Buea, Cameroon.
