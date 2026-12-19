# Methodology
## NHANES Dental Access Analysis

## 1. Study Design

This project uses a cross-sectional secondary data analysis approach based on publicly available data from the National Health and Nutrition Examination Survey (NHANES), 2017–2018 cycle.

The analysis examines unmet dental care and its relationship with selected demographic, socioeconomic, and health insurance characteristics.

The target population for the analysis consists of adults aged 30 years and above.

## 2. Data Source

Data were obtained from three NHANES 2017–2018 components:

- DEMO_J — Demographic data.
- OHQ_J — Oral Health Questionnaire.
- HIQ_J — Health Insurance Questionnaire.

The source files are available through the National Center for Health Statistics (NCHS).

Official data source: https://www.cdc.gov/nchs/nhanes/

## 3. Data Import and Integration

The NHANES XPT files were imported into IBM SPSS Statistics.

The demographic, oral health, and health insurance datasets were integrated using the participant sequence number (`SEQN`).

The demographic dataset was used as the base file, with the oral health and health insurance datasets matched to it.

The merged working dataset was saved as:

`Dental_Master.sav`

The import and merge workflow is documented in the SPSS syntax file.

## 4. Study Population

The analysis population was restricted to adults aged 30 years and above.

The age-domain indicator `AGE30PL` was used to identify the eligible population.

- Participants aged 30 years and above were included in the target analysis.
- Participants younger than 30 years were excluded from the target analysis.

The age restriction was handled through the domain specification in the Complex Samples procedures.

## 5. Outcome Variable Preparation

The primary outcome was unmet dental care.

The original NHANES variable `OHQ770` was used to construct the cleaned outcome variable `UNMET_CLEAN`.

The cleaning procedure involved:

- Retaining valid Yes and No responses.
- Excluding Refused responses (7).
- Excluding Don't know responses (9).

The resulting variable was used as the dependent variable in the Complex Samples logistic regression analysis.

## 6. Independent Variables

The following variables were included in the documented logistic regression model:

| Variable | Description | Model type |
|---|---|---|
| `DMDEDUC2` | Educational attainment | Categorical |
| `HIQ011` | Health insurance coverage | Categorical |
| `RIAGENDR` | Gender | Categorical |
| `RIDAGEYR` | Age in years | Continuous |
| `INDFMPIR` | Family income-to-poverty ratio | Continuous |

These variables were selected to examine demographic and socioeconomic characteristics associated with unmet dental care.

## 7. Complex Survey Design

NHANES uses a complex multistage probability sampling design. The analysis therefore used IBM SPSS Complex Samples procedures.

The documented survey design variables were:

| Component | Variable |
|---|---|
| Interview sample weight | `WTINT2YR` |
| Strata | `SDMVSTRA` |
| Primary sampling units | `SDMVPSU` |

The survey plan was saved as an SPSS Complex Samples plan file.

The final variance-estimation configuration must be verified against the final saved plan before the project is considered fully reproducible. The available SPSS outputs show different SRS estimator settings.

## 8. Statistical Analysis

Statistical analysis was performed using IBM SPSS Statistics.

The documented procedures included:

### 8.1 Descriptive and Frequency Analysis

Frequency analysis was performed to examine the distribution of the cleaned unmet dental care outcome.

The output included:

- Valid observations.
- Missing observations.
- Frequency of participants with unmet dental care.
- Frequency of participants without unmet dental care.
- Percentage and valid percentage distributions.

### 8.2 Complex Samples Logistic Regression

Complex Samples logistic regression was used to examine the relationship between unmet dental care and the selected independent variables.

**Dependent variable:**

`UNMET_CLEAN`

**Categorical predictors:**

- `DMDEDUC2`
- `HIQ011`
- `RIAGENDR`

**Continuous predictors:**

- `RIDAGEYR`
- `INDFMPIR`

**Analysis domain:**

`AGE30PL`

The analysis used the previously defined Complex Samples plan.

### 8.3 Complex Samples General Linear Model

A Complex Samples General Linear Model procedure was also documented.

The available output shows:

- Dependent variable: `INDFMPIR`
- Factor: `UNMET_CLEAN`
- Analysis domain: `AGE30PL`

This procedure was used to examine income-to-poverty ratio differences across unmet dental care categories.

## 9. Missing Data Handling

Missing and special response values were handled according to the variable definitions and SPSS analysis procedures.

For the primary outcome:

- Refused responses were excluded.
- Don't know responses were excluded.
- Valid Yes and No responses were retained.

The Complex Samples logistic regression procedure used cases with valid information for the variables required by the model.

Exclusion of an observation from a particular analysis does not necessarily imply deletion from the complete merged dataset.

## 10. Statistical Software

| Software | Purpose |
|---|---|
| IBM SPSS Statistics | Data preparation, descriptive analysis and statistical modelling |

Complex Samples procedures were used to account for the survey design information.

## 11. Reproducibility Workflow

The general workflow for reproducing the project is:

1. Obtain the NHANES 2017–2018 source datasets.
2. Import the required XPT files into SPSS.
3. Sort datasets using `SEQN`.
4. Merge demographic, oral health, and health insurance information.
5. Prepare the cleaned unmet dental care outcome.
6. Define the adult population domain using `AGE30PL`.
7. Configure the Complex Samples plan.
8. Perform descriptive and frequency analysis.
9. Conduct Complex Samples logistic regression.
10. Conduct the documented Complex Samples general linear model.
11. Review the SPSS output and verify the survey design settings.

Local file paths may need to be updated when reproducing the workflow on another computer.


