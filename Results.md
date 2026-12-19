# Results

## 1. Study Dataset and Analysis Population

The merged NHANES 2017–2018 dataset contained 9,254 records. The analysis focused on adults aged 30 years and above using the `AGE30PL` domain variable.

The Complex Samples logistic regression included 4,683 valid cases and 4,571 invalid cases for the specified model variables. The General Linear Model included 7,244 valid cases and 2,010 invalid cases.

These analysis-specific case counts differ because each model requires valid data for its own variables.

## 2. Frequency Distribution of Unmet Dental Care

The cleaned outcome variable, `UNMET_CLEAN`, had 8,367 valid observations and 887 missing observations.

| Outcome | Frequency | Percentage of valid observations |
|---|---:|---:|
| No unmet dental care | 7,027 | 84.0% |
| Unmet dental care | 1,340 | 16.0% |
| **Total valid** | **8,367** | **100.0%** |
| Missing | 887 | — |
| **Total records** | **9,254** | — |

These are unweighted frequencies. The percentages describe the valid observations in the frequency analysis and should not be interpreted as nationally representative prevalence estimates.

## 3. Complex Samples Descriptive Prevalence

The primary weighted prevalence estimate for unmet dental care among adults aged 30 years and above was obtained from the Complex Samples Tables analysis.

| Measure | Estimate |
|---|---:|
| Weighted prevalence of unmet dental care | **17.0%** |
| Standard error | 0.9 percentage points |
| 95% confidence interval | **15.1%–19.1%** |
| Unweighted valid observations | 4,661 |
| Unweighted observations with unmet dental care | 980 |
| Unweighted observations without unmet dental care | 3,681 |

This is the primary descriptive prevalence estimate for the adult 30-and-above domain. It accounts for the NHANES survey weight and complex sampling design used in the Complex Samples Tables procedure.

### 3.1 Model-specific weighted outcome distribution

The later Complex Samples logistic regression output reported a separate weighted outcome distribution among records available to that model:

| Outcome | Weighted count | Weighted percentage |
|---|---:|---:|
| No unmet dental care | 142,181,604.277 | 83.6% |
| Unmet dental care | 27,803,254.279 | 16.4% |
| **Model subpopulation total** | **169,984,858.556** | **100.0%** |

The **16.4%** figure is specific to the logistic regression output and its model-available records; it is not the primary descriptive prevalence estimate. The 17.0% and 16.4% estimates arise from different analysis populations/denominators and should not be presented as interchangeable.

The weighted mean age was 53.64 years, and the weighted mean family income-to-poverty ratio was 3.2054 in the logistic regression output.

## 4. Complex Samples Logistic Regression

A Complex Samples logistic regression model was fitted with unmet dental care as the dependent variable.

The model included:

- Education level (`DMDEDUC2`)
- Health insurance status (`HIQ011`)
- Sex (`RIAGENDR`)
- Age (`RIDAGEYR`)
- Family income-to-poverty ratio (`INDFMPIR`)

The analysis used the adults-aged-30-and-above domain and the NHANES survey design variables.

### 4.1 Model-level results

| Statistic | Result |
|---|---:|
| Valid cases | 4,683 |
| Invalid cases | 4,571 |
| Total records | 9,254 |
| Design degrees of freedom | 15 |
| Overall Wald F | 15.824 |
| Numerator df | 8 |
| Denominator df | 8 |
| Overall model significance | p < 0.001 |
| Cox and Snell pseudo R² | 0.108 |
| Nagelkerke pseudo R² | 0.184 |
| McFadden pseudo R² | 0.129 |

### 4.2 Tests of individual model effects

| Predictor | Wald F | Degrees of freedom | p-value |
|---|---:|---:|---:|
| Education level (`DMDEDUC2`) | 4.688 | 4, 12 | 0.016 |
| Health insurance (`HIQ011`) | 25.194 | 1, 15 | <0.001 |
| Sex (`RIAGENDR`) | 0.943 | 1, 15 | 0.347 |
| Age (`RIDAGEYR`) | 7.356 | 1, 15 | 0.016 |
| Income-to-poverty ratio (`INDFMPIR`) | 55.953 | 1, 15 | <0.001 |

At the 0.05 significance level, education, health insurance, age, and family income-to-poverty ratio showed statistically significant model effects. Sex did not show a statistically significant effect in this model.

### 4.3 Parameter estimates

The SPSS output presents parameter estimates for the response category **No unmet dental care**, with **Unmet dental care** as the reference outcome category.

| Predictor / category | B | Standard error | 95% CI lower | 95% CI upper | p-value |
|---|---:|---:|---:|---:|---:|
| Intercept | -0.469 | 0.437 | -1.401 | 0.464 | 0.301 |
| Education = 1 | -0.673 | 0.298 | -1.309 | -0.037 | 0.039 |
| Education = 2 | -0.748 | 0.255 | -1.291 | -0.205 | 0.010 |
| Education = 3 | -0.434 | 0.225 | -0.914 | 0.047 | 0.073 |
| Education = 4 | -0.667 | 0.236 | -1.169 | -0.165 | 0.013 |
| Education = 5 | Reference | — | — | — | — |
| Health insurance = 1 | 0.721 | 0.144 | 0.415 | 1.027 | <0.001 |
| Health insurance = 2 | Reference | — | — | — | — |
| Sex = 1 | -0.101 | 0.104 | -0.321 | 0.120 | 0.347 |
| Sex = 2 | Reference | — | — | — | — |
| Age | 0.016 | 0.006 | 0.003 | 0.029 | 0.016 |
| Income-to-poverty ratio | 0.415 | 0.056 | 0.297 | 0.534 | <0.001 |

The categorical codes are retained as they appear in the SPSS output. Their descriptive labels should be checked against the SPSS value labels before translating them into written category names.

The positive coefficients for age and income-to-poverty ratio indicate higher modelled odds of the response category No unmet dental care relative to the reference outcome, holding the other model variables constant. Interpretation of categorical coefficients depends on their stated reference categories.

## 5. Complex Samples General Linear Model

A Complex Samples General Linear Model was used to examine the relationship between unmet dental care and family income-to-poverty ratio.

- Dependent variable: `INDFMPIR`
- Factor: `UNMET_CLEAN`
- Domain: `AGE30PL`

### 5.1 Sample design information

| Statistic | Result |
|---|---:|
| Valid cases | 7,244 |
| Invalid cases | 2,010 |
| Total records | 9,254 |
| Design strata | 15 |
| Sampling units | 30 |
| Design degrees of freedom | 15 |
| Weighted subpopulation size | 170,103,513.363 |
| Weighted mean income-to-poverty ratio | 3.2039 |

### 5.2 Model results

| Statistic | Result |
|---|---:|
| R² | 0.088 |
| Wald F | 124.207 |
| Numerator df | 1 |
| Denominator df | 15 |
| p-value | <0.001 |

The factor `UNMET_CLEAN` had a statistically significant model effect.

### 5.3 Parameter estimates

| Parameter | Estimate | Standard error | 95% CI lower | 95% CI upper | p-value |
|---|---:|---:|---:|---:|---:|
| Intercept | 2.115 | 0.118 | 1.864 | 2.365 | <0.001 |
| `UNMET_CLEAN = 0.00` | 1.303 | 0.117 | 1.053 | 1.552 | <0.001 |
| `UNMET_CLEAN = 1.00` | Reference | — | — | — | — |

The estimated contrast indicates a difference in the family income-to-poverty ratio between the two outcome categories. The coding of the two categories should be confirmed against the final SPSS Variable View before assigning category names in this table.

## 6. Interpretation Summary

The descriptive frequency analysis showed that 16.0% of valid observations were classified as having unmet dental care, based on unweighted records.

The Complex Samples logistic regression identified statistically significant model effects for education, health insurance, age, and family income-to-poverty ratio. Sex was not statistically significant in the fitted model.

The General Linear Model identified a statistically significant difference in family income-to-poverty ratio between the two unmet dental care categories.

These findings describe associations in cross-sectional survey data and do not establish causal relationships.

## 7. Verification and Reporting Notes

- The frequency percentages are unweighted; the weighted estimates are reported separately.
- Categorical variable codes should be checked against their SPSS value labels before assigning descriptive names.
- The logistic regression output dated 15 December included a quasi-complete separation warning and uncertain model validity. The later output dated 16 December contains the parameter estimates reported above and should be treated as the later model run.
- The SPSS output contains both WR and WOR SRS-estimator plan configurations. The plan file used for the final model should be checked before the analysis is described as fully reproducible.
- All values in this document should be traceable to the corresponding SPSS output tables.
