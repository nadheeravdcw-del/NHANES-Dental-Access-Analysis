# Socioeconomic Determinants of Unmet Dental Care: NHANES 2017–2018

An independent secondary analysis of socioeconomic factors associated with unmet dental care among adults aged 30 years and above in the United States.

## Project overview

This project uses the 2017–2018 National Health and Nutrition Examination Survey (NHANES) to describe unmet dental care and examine its associations with selected demographic, socioeconomic and health-insurance characteristics.

The project also explores selected self-reported oral-health impacts, including mouth pain, difficulty with usual activities, and embarrassment or self-consciousness related to teeth, mouth or dentures. These secondary analyses should be interpreted as exploratory associations.

## Research objectives

1. Estimate the prevalence of unmet dental care among adults aged 30 years and above.
2. Describe its distribution across education, income and general health-insurance groups.
3. Explore associations between unmet dental care and selected oral-health-related impacts.
4. Examine socioeconomic correlates of unmet dental care using survey-adjusted logistic regression.

## Data source

**NHANES 2017–2018**

- `DEMO_J.XPT` — Demographic Variables and Sample Weights
- `OHQ_J.XPT` — Oral Health Questionnaire
- `HIQ_J.XPT` — Health Insurance Questionnaire

The three files were matched using `SEQN`, with the demographic file as the base. The OHQ component was administered during the household interview; CDC guidance specifies interview weights for OHQ-only analyses. If MEC data are added, the appropriate MEC weight must be considered.

Official source: https://wwwn.cdc.gov/nchs/nhanes/

Only public-use, de-identified NHANES data were used. Participant-level working datasets (`.sav`) are not included in this repository.

## Study population and dataset accounting

The saved SPSS output documents a merged working file of **9,254 records** and an adult-only working file of **4,741 records aged 30–80**. The primary survey-domain analysis is intended to retain the full survey file and define adults aged 30 years and above as a subpopulation, rather than deleting non-domain records before variance estimation.

The current SPSS Variable View screenshot confirms `AGE30PLUS` is coded 0 = Below 30 and 1 = 30 and above. However, the saved 15-Dec logistic output records the domain variable as `AGE30PL`, not `AGE30PLUS`. The current recovered command has been updated to `AGE30PLUS`, but the saved estimates have not been rerun with it; therefore the existing output cannot yet be assumed to match the current dataset.

## Key variables

| Variable | Description |
|---|---|
| `OHQ770` | Needed dental care during the past 12 months but could not obtain it |
| `DMDEDUC2` | Education level among adults aged 20 years and above |
| `INDFMPIR` | Family income-to-poverty ratio |
| `HIQ011` | General health-insurance coverage |
| `RIDAGEYR` | Age in years |
| `RIAGENDR` | Sex |
| `OHQ620` | Frequency of mouth pain |
| `OHQ640` | Frequency of difficulty with usual activities due to oral problems |
| `OHQ680` | Frequency of embarrassment/self-consciousness due to oral problems |

**Important:** `HIQ011` measures general health-insurance coverage, not dental-insurance coverage.

## Survey design and statistical methods

The saved Complex Samples plan supplied for review specifies:

- Weight: `WTINT2YR`
- Strata: `SDMVSTRA`
- Cluster: `SDMVPSU`
- Variance estimator: with replacement (WR)

This is consistent with CDC guidance for NHANES public-use variance estimation and with the OHQ component's household-interview setting. The analysis used IBM SPSS Statistics Complex Samples procedures. The adult 30+ population should be treated as a domain while retaining the full design file.

Documented procedures include weighted prevalence estimation, categorical comparisons, a Complex Samples general linear model for income-to-poverty ratio, and Complex Samples logistic regression. The logistic model includes education, general health-insurance coverage, sex, age and income-to-poverty ratio.

## Selected findings reported by the saved SPSS output

The primary adult-domain weighted prevalence estimate was **17.0% (95% CI 15.1%–19.1%)**, with 4,661 unweighted valid observations in the corresponding table. The adult `OHQ770` frequency had 4,663 valid responses; two special responses (Refused=7 and Don't know=9) were excluded when deriving `UNMET_CLEAN`, leaving 4,661 valid analytic observations.

The unweighted full-file frequency analysis reported 1,340 unmet-care responses among 8,367 valid observations (16.0%). This is not a survey-weighted prevalence estimate.

The later logistic-regression output reported significant model effects for education, general health-insurance coverage, age and income-to-poverty ratio; sex was not statistically significant. SPSS Variable View confirms `UNMET_CLEAN`: 0 = no unmet dental care and 1 = unmet dental care; the saved logistic output explicitly identifies **No unmet dental care** as the dependent response category and **Unmet dental care** as the reference category. Thus the reported coefficients describe the no-unmet versus unmet contrast, not unmet versus no-unmet. Do not reverse coefficient directions or interpret odds ratios without rerunning or carefully transforming the model. The model also reports limited design degrees of freedom; interpret inferential results cautiously.

The saved output also contains exploratory oral-health impact analyses. The numerical tables should be checked before making quantitative claims about those associations.

All results are cross-sectional associations and do not establish causality.

## Limitations

- Cross-sectional data do not establish temporal order or causality.
- Findings relate to the US civilian noninstitutionalized population in 2017–2018, not the current population.
- General health-insurance coverage is not equivalent to dental-insurance coverage.
- Missingness varies by variable and analysis.
- The logistic model has limited design degrees of freedom; estimates and p-values require cautious interpretation.
- The family income-to-poverty ratio and age are top-coded in NHANES.
- The SPSS binary dataset files have not yet undergone a direct independent binary-level validation in this repository workflow.

## Reproducibility and syntax

The `syntax/` directory contains:
- `01_data_import_merge_reconstructed.sps`: import, sort, merge and basic checking commands. The original saved library copy contains this same preparation workflow; it is not the complete statistical-analysis syntax.
- `recovered_commands_from_output.sps`: statistical command excerpts reconstructed from the saved SPSS output report. It is not a complete original analysis syntax file and should not be treated as a turnkey script.

File paths are placeholders. The adult-domain variable and outcome value labels were checked in SPSS Variable View. The user confirmed that the Complex Samples procedures were rerun using `AGE30PLUS` and the saved Complex Samples plan, and that the reported estimates remained unchanged. The two-record difference between `OHQ770` and `UNMET_CLEAN` is explained by excluding the Refused (7) and Don't know (9) responses. The complete end-to-end workflow has not yet been independently reproduced from raw XPT files. The complete end-to-end workflow has not yet been independently reproduced from raw XPT files.

## Project status

Independent research portfolio project; not peer-reviewed. A DOI will be added after a verified Zenodo archive is created.

## Author

Nadheera Manaal  
GitHub: https://github.com/nadheeravdcw-del

## Acknowledgements

The author acknowledges NCHS and CDC for making NHANES public-use data available.
