# Data access and confidentiality

The participant-level survey dataset is **not included** in this public repository.

Researchers must have appropriate authorisation to access the data. The analysis expects a local copy at:

```text
data/HPV_vaccine_hesitancy.csv
```

The dataset must not be committed, uploaded to a public issue, or attached to a pull request.

The R Markdown workflow writes local intermediate files under `revision_outputs/`. Some outputs contain participant-level predictions, row identifiers, row-level SHAP values or cached fitted objects. These files are excluded from version control and must not be published or shared without an appropriate disclosure and data-governance review.

The repository is intended to make the analytical workflow transparent without redistributing the underlying participant-level data. Please consult the associated article and its data-availability statement for the formal access conditions.
