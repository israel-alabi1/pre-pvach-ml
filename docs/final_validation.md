# Final validation record

## Source used for validation

The validation was performed against the knitted R Markdown output supplied with the project. The supplied output package included the analysis source, rendered analysis output, generated figures, and the participant-level CSV used for computation.

The participant-level CSV was used only as a validation input and is **not included in the public repository**.

## Validated sample structure

The analysis starts with 1,187 observations. After duplicate removal and complete-case analysis, the modelling dataset contains 1,156 observations:

- non-hesitant: 615
- hesitant: 541

The final held-out test set contains 231 observations.

## Validated test-set performance

| Model | AUC | 95% CI | Accuracy | Sensitivity | Specificity | F1 | Brier |
|---|---:|---:|---:|---:|---:|---:|---:|
| Logistic Regression | 0.869 | 0.824–0.914 | 0.771 | 0.731 | 0.805 | 0.749 | 0.1435 |
| Random Forest | 0.841 | 0.789–0.893 | 0.775 | 0.713 | 0.829 | 0.748 | 0.1627 |
| XGBoost | 0.870 | 0.825–0.915 | 0.766 | 0.722 | 0.805 | 0.743 | 0.1482 |

## Validated calibration

| Model | Intercept | Slope |
|---|---:|---:|
| Logistic Regression | −0.124 (−0.458 to 0.211) | 1.124 (0.820 to 1.427) |
| Random Forest | −0.062 (−0.356 to 0.232) | 1.460 (1.084 to 1.837) |
| XGBoost | −0.089 (−0.397 to 0.218) | 1.438 (1.071 to 1.805) |

## Validated pairwise DeLong tests

- Logistic Regression vs Random Forest: p = 0.0528
- Logistic Regression vs XGBoost: p = 0.9650
- Random Forest vs XGBoost: p = 0.0156

## Important correction

The supplied validated output reports:

```text
Random forest best mtry = 6
```

Therefore, the repository documentation uses **mtry = 6**. Any earlier project notes stating `mtry = 4` should be treated as superseded by the validated output.

## Validation limitation

R is not installed in the current repository-preparation environment, so the supplied analysis was not independently re-executed here. The validation therefore confirms that the supplied knitted output contains the reported results and that the repository source has been aligned to those validated results.

Before publication of the repository, the final recommended step is to run the R Markdown from a clean local R environment with the authorised dataset and capture the exact package environment using `renv`.
