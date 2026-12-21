# Final validation record

## Scope

This document records the status of repository-preparation checks. It is not a replacement for the article's Results section and does not reproduce numerical performance estimates.

## Analysis source

The revised end-to-end analysis is maintained in [`../R/01_replication_analysis.Rmd`](../R/01_replication_analysis.Rmd). The project author has confirmed that this revised analysis corresponds to the accepted manuscript.

The earlier pre-review workflow used a different modelling and validation design. It should remain in Git history for provenance, but it is not the authoritative analysis for the accepted article.

## Cohort consistency checks encoded in the script

The R Markdown source checks for:

- 1,156 complete-case observations;
- 615 non-hesitant observations; and
- 541 hesitant observations.

These checks are embedded in the analysis and are not independently revalidated in this document.

## Repository-preparation changes

- Updated the analysis input path to `data/HPV_vaccine_hesitancy.csv`.
- Removed the export of the complete-case participant-level dataset.
- Documented that `revision_outputs/` contains local intermediate and participant-level outputs and must not be published.
- Updated the README and reproducibility documentation to describe the revised nested-CV workflow rather than the superseded holdout workflow.

## Release checks still to complete

When the accepted manuscript and supplementary material are available for review:

1. Compare the reported methods and analysis settings against the source code.
2. Reconcile manuscript tables and figures with the corresponding generated outputs.
3. Confirm that the final dependency lockfile reproduces the revised analysis in a clean environment.
4. Review all files proposed for publication for participant-level or otherwise restricted information.
5. Add the final journal citation and DOI when assigned.

No participant-level dataset or generated participant-level analysis output should be included in the public repository.
