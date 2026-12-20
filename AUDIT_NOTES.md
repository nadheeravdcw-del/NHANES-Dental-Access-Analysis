# Project audit record

Audit date: 20 December 2026

## Materials inspected
- Public GitHub repository files: README, data dictionary, methodology, results, references and both SPSS syntax files.
- Uploaded SPSS Complex Samples plan `Dental_NHANES_Plan(2).csaplan`.
- Uploaded `Dental_Master.sav`, `Dental_Adults30Plus.sav` and `Dental_Adults30Plus_Clean.sav` file presence and file signatures.
- Saved SPSS output report `OUTPUT.docx`, including dataset counts, variable dictionary, frequency output and selected analysis tables.
- A saved Library copy of `01_data_import_merge.sps`.

## Confirmed from inspected material
- The saved output reports 9,254 records in `Dental_Master.sav`.
- The saved output reports 4,741 records in `Dental_Adults30Plus.sav`, with ages 30–80.
- The adult-only output reports 78 missing OHQ770 responses and 669 missing INDFMPIR values.
- The full-file `UNMET_CLEAN` frequency table reports 8,367 valid records, 887 missing, 1,340 unmet and 7,027 no unmet.
- The primary Complex Samples table is transcribed as 17.0% weighted prevalence, SE 0.9 percentage points, 95% CI 15.1%–19.1%, with 4,661 unweighted valid observations.
- The uploaded plan explicitly specifies `WTINT2YR`, `SDMVSTRA`, `SDMVPSU`, one stage and WR estimation.
- CDC's OHQ documentation states that OHQ was administered during the household interview and recommends interview weights for OHQ analyses; CDC variance guidance describes WR estimation and use of masked strata/PSU variables.
- The available original Library syntax copy documents import, sort, merge and basic frequency checks. It is not the full statistical analysis syntax.
- The repository's statistical syntax file is a set of recovered command excerpts from the output report.

## Issues corrected in repository documentation
- Reconciled survey-plan wording with the uploaded WR plan; removed the previous claim that the supplied plan itself remained ambiguous between WR and WOR.
- Clarified that `HIQ011` measures general health insurance, not dental insurance.
- Distinguished the adult-only working file from the full-file domain-analysis approach.
- Flagged the `AGE30PL` domain name from recovered syntax for direct verification against the master SAV file; do not assume it is interchangeable with `AGE30PLUS`.
- Flagged the `UNMET_CLEAN(HIGH)` event-direction issue: the numeric value labels must be checked before interpreting coefficient direction.
- Removed unsupported quantitative assertions for secondary oral-health impacts until their tables are fully transcribed.
- Clarified that the repository does not contain a validated, complete end-to-end analysis syntax.

## Outstanding verification before a DOI release
1. Open `Dental_Master.sav` in SPSS and verify variable names, value labels and missing-value definitions for `UNMET_CLEAN`, `AGE30PL` (or the actual adult-domain variable), `AGE30PLUS`, and the survey design fields.
2. Confirm that the saved `.csaplan` is the exact plan used for the 17.0% table, logistic model and GLM.
3. Confirm the logistic outcome event and reference category from the SPSS output/Variable View; then reconcile the coefficient table.
4. Re-run the analysis from the original NHANES XPT files with the full survey file retained for domain estimation and compare all reported estimates.
5. Verify secondary OHQ620/OHQ640/OHQ680 analyses with their exact weighted estimates, standard errors, confidence intervals and denominators.
6. Consider whether the logistic model is statistically reliable given its limited denominator degrees of freedom and reported quasi-complete-separation warning in an earlier run.

## Binary-file validation limitation
The three uploaded `.sav` files were identified as SPSS system files, but a compatible SAV reader was not available in the execution environment. Their internal records, variable metadata, data consistency and equivalence were therefore not directly validated here. No claim of a successful binary-level comparison is made.

## Release status
Do not publish a DOI-bearing release until the outstanding SPSS checks are completed. No participant-level SAV files should be committed to the public repository.
