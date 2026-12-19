# Socioeconomic Determinants of Unmet Dental Care: NHANES 2017–2018

An independent secondary analysis of socioeconomic factors associated with unmet dental care and oral-health-related impacts among adults aged 30 years and above in the United States.

## Project overview

This project examines the relationship between socioeconomic characteristics and unmet dental care among US adults aged 30 years and above, using data from the National Health and Nutrition Examination Survey (NHANES) 2017–2018.

The analysis also explores how unmet dental care is associated with selected oral-health-related impacts, including mouth pain, difficulty performing usual work or school activities, and embarrassment or self-consciousness related to teeth, mouth or dentures.

## Research objectives

1. Estimate the prevalence of unmet dental care among adults aged 30 years and above.
2. Examine its distribution across education, income and health-insurance groups.
3. Assess associations between unmet dental care and selected oral-health-related impacts.
4. Evaluate socioeconomic predictors of unmet dental care using survey-adjusted logistic regression.

## Data source

**National Health and Nutrition Examination Survey (NHANES), 2017–2018**

Data files used:

- `DEMO_J.XPT` — Demographic Variables and Sample Weights
- `OHQ_J.XPT` — Oral Health Questionnaire
- `HIQ_J.XPT` — Health Insurance Questionnaire

NHANES is conducted by the US National Center for Health Statistics (NCHS), part of the Centers for Disease Control and Prevention (CDC).

Official source: https://wwwn.cdc.gov/nchs/nhanes/

The analysis uses publicly available, de-identified survey data. Individual-level NHANES data files are not redistributed in this repository.

## Study population

Adults aged 30 years and above in the 2017–2018 NHANES cycle.

The analysis uses the NHANES complex survey design and retains the full survey dataset for appropriate adult-subpopulation estimation.

## Key variables

| Variable | Description |
|---|---|
| `OHQ770` | Needed dental care but could not obtain it in the past year |
| `DMDEDUC2` | Education level |
| `INDFMPIR` | Family income-to-poverty ratio |
| `HIQ011` | General health-insurance coverage |
| `RIDAGEYR` | Age in years |
| `RIAGENDR` | Sex |
| `OHQ620` | Frequency of mouth pain |
| `OHQ640` | Frequency of difficulty with usual work or school activities due to oral problems |
| `OHQ680` | Frequency of embarrassment or self-consciousness due to oral problems |

**Important:** `HIQ011` measures general health-insurance coverage, not dental-insurance coverage.

## Statistical methods

Analyses were performed using IBM SPSS Statistics and the Complex Samples procedures.

The survey design incorporated:

- `WTINT2YR` — two-year interview weight
- `SDMVSTRA` — masked variance pseudo-stratum
- `SDMVPSU` — masked variance pseudo-primary sampling unit

The adult population aged 30 years and above was specified as a survey subpopulation.

Analyses included:

- Survey-weighted prevalence estimation
- Survey-adjusted categorical comparisons
- Survey-adjusted comparisons of income
- Survey-adjusted logistic regression
- Estimation of standard errors and 95% confidence intervals

The adjusted logistic regression included education, general health-insurance coverage, sex, age and family income-to-poverty ratio.

## Selected findings

The survey-weighted prevalence of unmet dental care among adults aged 30 years and above was estimated at **17.0% (95% CI: 15.1–19.1%)**.

Descriptive analyses indicated differences in unmet dental care across education and insurance groups.

Adults reporting unmet dental care also reported more frequent oral-health-related impacts, including mouth pain, difficulty with usual activities and embarrassment.

The adjusted regression identified statistically significant associations involving education, general health-insurance coverage, age and family income-to-poverty ratio. Sex was not statistically significant.

These findings represent associations and should not be interpreted as causal effects.

## Limitations

- The analysis is cross-sectional and cannot establish causality.
- Findings represent the US civilian noninstitutionalized population during 2017–2018, not the current population.
- General health-insurance coverage should not be interpreted as dental-insurance coverage.
- Missing observations resulted in variable-specific analytic sample sizes.
- Survey-design degrees of freedom were limited; regression estimates should be interpreted cautiously.
- The income-to-poverty ratio is top-coded at 5 in NHANES.

## Reproducibility and syntax documentation

The `syntax/` directory contains two documentation files:

- `syntax/01_data_import_merge_reconstructed.sps` — a reconstructed script documenting the import, sorting and merging workflow for the three NHANES data files. It is provided as a workflow reference and has not been independently validated as a complete executable script.
- `syntax/recovered_commands_from_output.sps` — statistical command excerpts recovered from the saved SPSS output report. These are not the complete original syntax; some formatting and command details were reconstructed from the report text.

The complete original SPSS syntax files were not retained. Therefore, these files should be treated as reconstructed documentation, not as a fully validated, end-to-end reproducibility package. Review file paths, variable coding and survey-plan settings before attempting to run them.

Additional project documentation is provided in `DATA_DICTIONARY.md`, `METHODOLOGY.md` and `Results.md`. The original NHANES data should be obtained directly from the CDC.

## Project status

Independent research portfolio project. This repository is not a peer-reviewed journal publication. A DOI will be added after the first verified Zenodo archive.

## Citation

Citation information and the DOI will be added after the initial archived release.

## Author

Nadheera Manaal  
GitHub: https://github.com/nadheeravdcw-del

## Acknowledgements

The author acknowledges the National Center for Health Statistics (NCHS) and the Centers for Disease Control and Prevention (CDC) for making NHANES data publicly available.
