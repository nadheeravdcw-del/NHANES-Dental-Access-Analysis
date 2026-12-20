# Data Dictionary
## NHANES Dental Access Analysis (2017–2018)

## 1. Dataset overview

| Attribute | Description |
|---|---|
| Source | NHANES 2017–2018 |
| Population of interest | Adults aged 30 years and above |
| Design | Cross-sectional complex survey |
| Software | IBM SPSS Statistics |
| Working master file | `Dental_Master.sav` |
| Adult-only working file | `Dental_Adults30Plus.sav` |
| Matching key | `SEQN` |

The saved SPSS output documents 9,254 records in the merged master file and 4,741 records in the adult-only file. These counts are taken from the output report; the binary SAV files have not been independently decoded in this environment.

## 2. Source components

| File | Component |
|---|---|
| `DEMO_J.XPT` | Demographics and sample weights |
| `OHQ_J.XPT` | Oral Health Questionnaire |
| `HIQ_J.XPT` | Health Insurance Questionnaire |

The files were matched by `SEQN`, using DEMO_J as the base file.

## 3. Demographic and socioeconomic variables

| Variable | Description | Role |
|---|---|---|
| `RIDAGEYR` | Age in years at screening; top-coded at 80 | Domain and continuous predictor |
| `RIAGENDR` | Sex (1 male, 2 female) | Categorical predictor |
| `DMDEDUC2` | Education level, adults 20+ | Categorical predictor |
| `INDFMPIR` | Family income-to-poverty ratio; top-coded at 5.00 | Continuous predictor |

For `DMDEDUC2`, codes 1–5 are substantive education categories; 7 (refused) and 9 (don't know) are special response codes and should not be analysed as substantive education levels. The saved adult-file output reports two code-7 and ten code-9 records.

## 4. Oral-health variables

| Variable | Description | Role |
|---|---|---|
| `OHQ770` | During the past 12 months, needed dental care but could not get it | Primary outcome source |
| `OHQ620` | Frequency of painful aching anywhere in the mouth during the last year | Secondary oral-health measure |
| `OHQ640` | Frequency of difficulty doing usual jobs/attending school because of teeth, mouth or denture problems | Secondary oral-health measure |
| `OHQ680` | Frequency of feeling self-conscious/embarrassed because of teeth, mouth or dentures | Secondary oral-health measure |

For `OHQ770`: 1=Yes, 2=No, 7=Refused, 9=Don't know. Codes 7 and 9 are not valid Yes/No outcome categories.

For `OHQ620`, `OHQ640` and `OHQ680`, the standard response categories are 1=Very often, 2=Fairly often, 3=Occasionally, 4=Hardly ever, 5=Never, with 7=Refused and 9=Don't know. Consult the cycle-specific codebook for variable-specific eligibility and coding.

## 5. Health-insurance variable

| Variable | Description | Role |
|---|---|---|
| `HIQ011` | Covered by health insurance or another health care plan | Categorical predictor |

Codes: 1=Yes, 2=No, 7=Refused, 9=Don't know. This variable measures general health-insurance coverage, not dental coverage.

## 6. Derived variables and domain

### `UNMET_CLEAN`

Derived from `OHQ770` by retaining valid Yes/No responses and excluding refused/don't-know responses. SPSS Variable View screenshot confirms value labels: 0 = No unmet dental care; 1 = Unmet dental care. Thus `UNMET_CLEAN(HIGH)` requests unmet dental care as the modelled event.

### Adult domain indicator

SPSS Variable View screenshot confirms `AGE30PLUS`: 0 = Below 30; 1 = 30 and above. The recovered command excerpt has been corrected to use `AGE30PLUS` in the DOMAIN statement with `US(1.00)`. The screenshot was of `Dental_NHANES_Analysis.sav`; it verifies the variable shown in that open dataset, but not the internal contents of every saved SAV copy or whether prior output was rerun with this name.

## 7. Complex survey design

The uploaded `.csaplan` file specifies:

| Component | Setting |
|---|---|
| Weight | `WTINT2YR` |
| Strata | `SDMVSTRA` |
| PSU/cluster | `SDMVPSU` |
| Number of stages | 1 |
| Variance estimator | WR (with replacement) |

The OHQ documentation states that it was administered during the household interview and that interview weights should be used for OHQ analyses, unless MEC data are joined. The WR setting is also consistent with NCHS variance-estimation guidance for public-use masked variance units.

## 8. Model variables

The recovered logistic-regression command specifies:
- Outcome: `UNMET_CLEAN` (0 = no unmet dental care; 1 = unmet dental care), with the command option `(HIGH)`; unmet dental care is the event.
- Categorical predictors: `DMDEDUC2`, `HIQ011`, `RIAGENDR`.
- Continuous predictors: `RIDAGEYR`, `INDFMPIR`.
- Domain: `AGE30PLUS = 1` (30 and above).
- Plan: `Dental_NHANES_Plan.csaplan`.

Because `(HIGH)` requests the higher-coded outcome category, the verified labels mean unmet dental care is the modelled event. Confirm reference categories and parameter-table coding before interpreting coefficient direction.

## 9. Missing data and sample counts

The saved output reports the following in the adult-only file (N=4,741):
- `INDFMPIR`: 4,072 valid; 669 missing.
- `OHQ770`: 4,663 valid; 78 missing.
- `DMDEDUC2`: 4,741 non-system-missing, including special response codes 7 and 9.
- `RIAGENDR`, `HIQ011`, `OHQ620`, `OHQ640`, `OHQ680`: 4,741 valid in the reported frequency output.

The full master-file outcome frequency output reports 8,367 valid `UNMET_CLEAN` observations and 887 missing. These counts are analysis-output evidence, not a substitute for checking the SAV files directly.

## 10. Data privacy

Do not commit participant-level SAV files or other respondent-level data to the public repository. Obtain original XPT data and documentation directly from CDC/NCHS.

## 11. Official documentation

- DEMO_J: https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles/DEMO_J.htm
- OHQ_J: https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles/OHQ_J.htm
- HIQ_J: https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles/HIQ_J.htm
- Weighting guidance: https://wwwn.cdc.gov/nchs/nhanes/tutorials/weighting.aspx
- Variance estimation: https://wwwn.cdc.gov/nchs/nhanes/tutorials/varianceestimation.aspx
