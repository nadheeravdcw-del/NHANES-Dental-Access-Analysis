# Data Dictionary
## NHANES Dental Access Analysis

## 1. Project and Dataset Information

| Attribute | Description |
|---|---|
| Project | NHANES Dental Access Analysis |
| Data source | National Health and Nutrition Examination Survey (NHANES) |
| Survey cycle | 2017–2018 |
| Population of interest | Adults aged 30 years and above |
| Study data type | Cross-sectional survey data |
| Statistical software | IBM SPSS Statistics |
| Data preparation format | NHANES XPT files |
| Working dataset | `Dental_Master.sav` |
| Participant matching variable | `SEQN` |

## 2. NHANES Source Files

The analysis dataset was prepared using three NHANES data components.

| File name | Component | Description |
|---|---|---|
| `DEMO_J.XPT` | Demographics | Demographic characteristics and survey design information |
| `OHQ_J.XPT` | Oral Health Questionnaire | Oral health-related questionnaire information |
| `HIQ_J.XPT` | Health Insurance Questionnaire | Health insurance coverage information |

The three datasets were merged using the participant sequence number (`SEQN`), with the demographic dataset serving as the base file.

## 3. Participant Identifier

| Variable | Description | Type | Purpose |
|---|---|---|---|
| `SEQN` | Respondent sequence number | Numeric identifier | Used to match participants across NHANES data files |

`SEQN` is an identification and matching variable. It is not an analytical predictor or outcome.

## 4. Demographic Variables — DEMO_J

| Variable | Full description | Type | Role in analysis |
|---|---|---|---|
| `RIDAGEYR` | Age in years at screening | Numeric | Continuous demographic predictor and age-domain definition |
| `RIAGENDR` | Gender of participant | Categorical | Categorical predictor |
| `DMDEDUC2` | Education level of adults aged 20 years and above | Categorical | Socioeconomic predictor |
| `INDFMPIR` | Family income-to-poverty ratio | Numeric | Socioeconomic predictor |

### Original NHANES response coding

**RIAGENDR**

| Code | Category |
|---|---|
| 1 | Male |
| 2 | Female |

**DMDEDUC2**

| Code | Category |
|---|---|
| 1 | Less than 9th grade |
| 2 | 9–11th grade |
| 3 | High school graduate or GED |
| 4 | Some college or Associate of Arts degree |
| 5 | College graduate or above |
| 7 | Refused |
| 9 | Don't know |

**INDFMPIR**

A continuous ratio representing family income relative to the federal poverty guideline. Higher values indicate higher income relative to the poverty threshold. NHANES top-codes values at 5.00.

**RIDAGEYR**

Age in years at screening. NHANES top-codes ages at 80 years as 80.

## 5. Oral Health Variables — OHQ_J

| Variable | Description | Type | Role in analysis |
|---|---|---|---|
| `OHQ770` | Needed dental care during the past 12 months but could not get it | Categorical | Source variable for the derived outcome |
| `OHQ620` | Frequency of painful aching anywhere in the mouth during the past year | Categorical | Oral health questionnaire variable |
| `OHQ640` | Frequency of difficulty doing usual jobs or attending school because of teeth, mouth, or denture problems during the past year | Categorical | Oral health questionnaire variable |
| `OHQ680` | Frequency of feeling self-conscious or embarrassed because of teeth, mouth, or dentures during the past year | Categorical | Oral health questionnaire variable |

### Original response categories

**OHQ770**

| Code | Category |
|---|---|
| 1 | Yes |
| 2 | No |
| 7 | Refused |
| 9 | Don't know |

**OHQ620, OHQ640 and OHQ680**

| Code | Category |
|---|---|
| 1 | Very often |
| 2 | Fairly often |
| 3 | Occasionally |
| 4 | Hardly ever |
| 5 | Never |
| 7 | Refused |
| 9 | Don't know |

Special response codes should be interpreted according to the original NHANES variable documentation.

## 6. Health Insurance Variable — HIQ_J

| Variable | Description | Type | Role in analysis |
|---|---|---|---|
| `HIQ011` | Covered by health insurance or another health care plan | Categorical | Categorical predictor |

### Original response coding

| Code | Category |
|---|---|
| 1 | Yes |
| 2 | No |
| 7 | Refused |
| 9 | Don't know |

## 7. Derived and Analysis Variables

These variables were created or used during project data preparation and statistical analysis.

### 7.1 UNMET_CLEAN

| Attribute | Description |
|---|---|
| Variable name | `UNMET_CLEAN` |
| Variable type | Categorical |
| Source variable | `OHQ770` |
| Purpose | Represents unmet dental care |
| Use | Dependent/outcome variable in Complex Samples logistic regression |

**Derivation and handling:**

- Derived from the original NHANES variable `OHQ770`.
- Valid Yes and No responses were retained for the cleaned outcome.
- Refused (7) and Don't know (9) responses were excluded from the cleaned outcome.
- The cleaned variable was used as the dependent variable in the logistic regression analysis.

The exact numerical labels assigned to the cleaned categories should follow the final SPSS Variable View and value labels.

### 7.2 AGE30PL

| Attribute | Description |
|---|---|
| Variable name | `AGE30PL` |
| Variable type | Analysis-domain indicator |
| Source variable | `RIDAGEYR` |
| Purpose | Identifies participants aged 30 years and above |
| Use | Defines the target population for analysis |

**Population restriction:**

- Includes participants aged 30 years and above.
- Excludes participants younger than 30 years from the target analysis.
- Used as the domain variable in Complex Samples procedures.

This variable defines the analysis population. It is not an independent clinical outcome or predictor.

## 8. Complex Survey Design Variables

The following variables are used to account for NHANES' complex survey sampling design.

| Variable | Description | Type | Role |
|---|---|---|---|
| `WTINT2YR` | Full-sample 2-year interview sample weight | Numeric | Analysis weight |
| `SDMVSTRA` | Masked variance unit pseudo-stratum | Categorical/design identifier | Survey stratification |
| `SDMVPSU` | Masked variance unit pseudo-PSU | Categorical/design identifier | Survey clustering |

### Survey design configuration documented in SPSS

| Component | Variable or setting |
|---|---|
| Weight | `WTINT2YR` |
| Strata | `SDMVSTRA` |
| Cluster | `SDMVPSU` |
| Estimation | Complex Samples procedures |

The saved SPSS outputs contain more than one SRS estimator setting. The final plan configuration must be verified before the exact variance-estimation setting is declared as final.

The appropriate NHANES weight should also be checked against the questionnaire components and variables included in the final analysis.

## 9. Variables Used in the Logistic Regression Model

The documented Complex Samples logistic regression model includes:

| Variable | Model role |
|---|---|
| `UNMET_CLEAN` | Dependent variable |
| `DMDEDUC2` | Categorical predictor |
| `HIQ011` | Categorical predictor |
| `RIAGENDR` | Categorical predictor |
| `RIDAGEYR` | Continuous predictor |
| `INDFMPIR` | Continuous predictor |
| `AGE30PL` | Analysis-domain restriction |

The model uses the Complex Samples plan containing the survey weight, strata and cluster variables.

## 10. Missing Data and Special Response Handling

NHANES questionnaire variables may contain special response codes, including:

- Refused (7 or variable-specific equivalents).
- Don't know (9 or variable-specific equivalents).
- System-missing values.

For `UNMET_CLEAN`, Refused (7) and Don't know (9) responses from `OHQ770` were excluded from the cleaned outcome categories.

For other variables, missing-value handling depends on the variable and the statistical procedure. The Complex Samples logistic regression output indicates that cases with invalid data for the analysis variables are not included in the corresponding model calculations.

Excluding a response from an outcome variable does not necessarily mean the participant was deleted from the entire working dataset.

## 11. Data Preparation Workflow

The documented workflow consists of:

1. Importing `DEMO_J.XPT`.
2. Importing `OHQ_J.XPT`.
3. Importing `HIQ_J.XPT`.
4. Sorting datasets by `SEQN`.
5. Merging the datasets using `SEQN`.
6. Saving the merged working dataset as `Dental_Master.sav`.
7. Preparing the cleaned unmet dental care outcome.
8. Defining the adult age-domain restriction.
9. Preparing the Complex Samples plan.
10. Conducting the statistical analyses in IBM SPSS Statistics.

## 12. Data Availability and Privacy

The original NHANES datasets are publicly available through the National Center for Health Statistics (NCHS).

The repository documents the data preparation and analytical workflow. Participant-level working datasets should not be uploaded to the public repository.

Official NHANES website:

https://www.cdc.gov/nchs/nhanes/

## 13. Reproducibility Notes

To reproduce the project:

1. Download the required NHANES 2017–2018 source files.
2. Review the original NHANES variable documentation.
3. Update local file paths in the SPSS syntax.
4. Import and merge the source files using `SEQN`.
5. Apply the documented outcome and age-domain preparation.
6. Verify the survey design plan and weight selection.
7. Run the statistical procedures using IBM SPSS Statistics.

The SPSS syntax and output files should be reviewed together when reproducing the analysis.

