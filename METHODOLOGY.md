# Methodology
## NHANES Dental Access Analysis

## 1. Study design

Independent cross-sectional secondary analysis of NHANES 2017–2018 public-use data. The target population is adults aged 30 years and above.

## 2. Data source and integration

Three components were used:
- DEMO_J: demographics and sample weights.
- OHQ_J: Oral Health Questionnaire.
- HIQ_J: Health Insurance Questionnaire.

The files were imported into IBM SPSS Statistics, sorted by `SEQN`, and matched using `SEQN`, with DEMO_J as the base file. The saved output documents 9,254 records in the merged working file.



## 3. Study population and domain handling

The target analytic population is adults aged 30 years and above. The saved output documents 4,741 records in a separate adult-only working file.

For design-based domain estimation, the full survey file should be retained and the age group specified as a subpopulation/domain. The SPSS Variable View confirms `AGE30PLUS` is coded 0 = Below 30 and 1 = 30 and above. The recovered Complex Samples command excerpt has been corrected to use `AGE30PLUS` with `US(1.00)`. However, the saved 15-Dec logistic output records `AGE30PL` in its original DOMAIN syntax. The current screenshot confirms `AGE30PLUS` in the open dataset, but the saved estimates have not been rerun using this corrected name. The separate adult-only SAV file should not replace the full design file for domain variance estimation.

## 4. Outcome definition

The primary outcome is unmet dental care, based on `OHQ770`: whether the participant needed dental care during the preceding 12 months but could not obtain it.

A derived variable, `UNMET_CLEAN`, retains valid Yes/No responses and excludes Refused (7) and Don't know (9). In the adult-domain output, raw `OHQ770` had 4,663 valid responses; two special-code responses (7 and 9) were excluded from the cleaned outcome, leaving 4,661 valid `UNMET_CLEAN` observations. SPSS Variable View confirms `UNMET_CLEAN`: 0 = no unmet dental care and 1 = unmet dental care. The saved logistic output explicitly labels No unmet dental care as the dependent response category and Unmet dental care as the reference category. The reported coefficients therefore describe the no-unmet versus unmet contrast. This output label, rather than an assumption based on the command option, governs interpretation.

## 5. Explanatory variables

- `DMDEDUC2`: educational attainment among adults 20+.
- `HIQ011`: general health-insurance coverage (not dental insurance).
- `RIAGENDR`: sex.
- `RIDAGEYR`: age in years.
- `INDFMPIR`: family income-to-poverty ratio.

Special response codes such as refused and don't know must be treated according to the variable-specific codebook and missing-value settings.

## 6. Complex survey design

The uploaded SPSS Complex Samples plan specifies:
- Interview weight: `WTINT2YR`.
- Strata: `SDMVSTRA`.
- PSU: `SDMVPSU`.
- One sampling stage.
- With-replacement (WR) variance estimation.

This configuration is consistent with the OHQ household-interview documentation and NCHS guidance describing public-use masked variance units and with-replacement variance estimation. Confirm that the same plan file was selected for each final output table/model before describing the entire analysis as using one consistent plan.

## 7. Statistical procedures documented in the output

### 7.1 Frequency analysis

Unweighted frequencies were generated for the cleaned outcome and relevant variables. These frequencies describe the observed valid records and are not nationally representative prevalence estimates.

### 7.2 Complex Samples descriptive prevalence

A Complex Samples Tables procedure estimated the adult-domain weighted prevalence of unmet dental care, with standard error and 95% confidence interval. The saved output reports 17.0% (SE 0.9 percentage points; 95% CI 15.1%–19.1%) with 4,661 unweighted valid observations.

### 7.3 Complex Samples logistic regression

The recovered command specifies `UNMET_CLEAN` as the dependent variable and education, general health-insurance coverage, sex, age and income-to-poverty ratio as predictors. The corrected recovered command uses `AGE30PLUS = 1` (30 and above). The user confirmed that the Complex Samples analyses were rerun using this corrected domain variable and the saved plan, and that the reported estimates remained unchanged. The saved parameter table identifies No unmet dental care as the dependent response category and Unmet dental care as the reference category; the reported coefficients describe this contrast.

### 7.4 Complex Samples general linear model

The recovered command specifies `INDFMPIR` as the dependent variable and `UNMET_CLEAN` as a factor, within the adult domain. This examines differences in family income-to-poverty ratio across unmet-care categories. Category labels must be checked before assigning group names to parameter estimates.

### 7.5 Secondary oral-health measures

The project also explores OHQ620, OHQ640 and OHQ680. Report these analyses only with their corresponding sample sizes, weighted estimates and uncertainty measures. Avoid claims of a quantified association where the relevant output table has not been transcribed and verified.

## 8. Missing data

Missingness is variable- and model-specific. The adult-only frequency output reports 78 missing OHQ770 responses and 669 missing INDFMPIR values. Of the 4,663 non-missing OHQ770 responses, the two Refused/Don't know special-code responses were excluded when constructing `UNMET_CLEAN`, resulting in 4,661 valid outcome records. The full-file frequency output reports 8,367 valid and 887 missing observations for `UNMET_CLEAN`.

The logistic model output reports 4,683 valid and 4,571 invalid records across the full working file; the GLM output reports 7,244 valid and 2,010 invalid. These procedure-level counts must not be described as the adult-domain sample size without checking the SPSS output's domain and case-processing tables.

## 9. Software and reproducibility

IBM SPSS Statistics was used for data preparation and Complex Samples analysis. The repository contains an import/merge workflow script and command excerpts recovered from the output report. It does not currently contain a verified complete end-to-end analysis syntax file.

A complete reproducibility check requires rerunning the import, merge, recoding, plan setup and all reported procedures in SPSS against the original NHANES XPT files, then comparing the resulting output with the archived tables.
