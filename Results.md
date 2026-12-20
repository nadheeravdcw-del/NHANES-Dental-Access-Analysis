# Results

## 1. Dataset and analysis populations

The saved SPSS output documents 9,254 records in the merged NHANES 2017–2018 working dataset and 4,741 records in the adult-only file (ages 30–80).

The separate adult-only file is not a substitute for the full dataset when estimating domain variances. The recovered Complex Samples commands specify an adult-domain indicator named `AGE30PL`; its exact coding should be confirmed in the master SAV file before rerunning.

The saved logistic-regression output reports 4,683 valid and 4,571 invalid records across the working file. The General Linear Model output reports 7,244 valid and 2,010 invalid records. These are procedure-level case counts and should not be presented as adult-only sample sizes without checking the domain-specific case-processing output.

## 2. Unweighted frequency distribution

The full-file frequency analysis of `UNMET_CLEAN` reported:

| Outcome | Frequency | Percentage of valid observations |
|---|---:|---:|
| No unmet dental care | 7,027 | 84.0% |
| Unmet dental care | 1,340 | 16.0% |
| **Total valid** | **8,367** | **100.0%** |
| Missing | 887 | — |
| **Total records** | **9,254** | — |

These are unweighted observed frequencies. The 16.0% is not a survey-weighted national prevalence estimate.

## 3. Adult-domain weighted prevalence

The saved Complex Samples Tables output reports the following estimate for adults aged 30 years and above:

| Measure | Estimate |
|---|---:|
| Weighted prevalence of unmet dental care | **17.0%** |
| Standard error | 0.9 percentage points |
| 95% confidence interval | **15.1%–19.1%** |
| Unweighted valid observations | 4,661 |
| Unweighted observations with unmet dental care | 980 |
| Unweighted observations without unmet dental care | 3,681 |

This is the primary weighted prevalence estimate transcribed from the saved SPSS output. The uploaded plan specifies `WTINT2YR`, `SDMVSTRA`, `SDMVPSU` and WR variance estimation. The exact plan-to-output linkage should still be checked in SPSS.

## 4. Complex Samples logistic regression

The saved later logistic-regression output reports 4,683 valid and 4,571 invalid records. The model includes:
- Education (`DMDEDUC2`)
- General health-insurance coverage (`HIQ011`)
- Sex (`RIAGENDR`)
- Age (`RIDAGEYR`)
- Family income-to-poverty ratio (`INDFMPIR`)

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

The model's small denominator degrees of freedom warrant caution when interpreting inferential statistics.

### 4.2 Tests of model effects

| Predictor | Wald F | df | p-value |
|---|---:|---:|---:|
| Education (`DMDEDUC2`) | 4.688 | 4, 12 | 0.016 |
| Health insurance (`HIQ011`) | 25.194 | 1, 15 | <0.001 |
| Sex (`RIAGENDR`) | 0.943 | 1, 15 | 0.347 |
| Age (`RIDAGEYR`) | 7.356 | 1, 15 | 0.016 |
| Income-to-poverty ratio (`INDFMPIR`) | 55.953 | 1, 15 | <0.001 |

The output reports statistically significant model effects for education, general health-insurance coverage, age and income-to-poverty ratio. Sex was not statistically significant in this model.

### 4.3 Parameter estimates and outcome coding

The previously transcribed parameter table contains coefficients for a stated response category of “No unmet dental care” and a stated reference category of “Unmet dental care.” However, the recovered command uses `UNMET_CLEAN(HIGH)`, which requests the higher-coded outcome category. The exact numeric recode and value labels have not yet been checked in the master SAV file.

**Accordingly, coefficient direction and category-specific interpretation are withheld pending verification of the `UNMET_CLEAN` value labels and the SPSS parameter table.** The coefficients must not be converted into odds ratios or interpreted directionally until that check is complete.

## 5. Complex Samples General Linear Model

The saved output reports a Complex Samples GLM with:
- Dependent variable: `INDFMPIR`
- Factor: `UNMET_CLEAN`
- Domain: adults aged 30 years and above

### 5.1 Design and model results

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
| R² | 0.088 |
| Wald F | 124.207 |
| Numerator df | 1 |
| Denominator df | 15 |
| p-value | <0.001 |

The output indicates a statistically significant difference in income-to-poverty ratio across the modelled outcome categories. The category coding and parameter labels should be checked before assigning group-specific interpretations.

## 6. Secondary oral-health measures

The project includes OHQ620 (mouth pain), OHQ640 (difficulty with usual activities due to oral problems) and OHQ680 (embarrassment/self-consciousness). Descriptive or inferential claims for these measures should be added only after the corresponding weighted tables, denominators and confidence intervals have been verified. No numerical estimates are supplied in this section.

## 7. Interpretation and limitations

The output supports reporting a 17.0% adult-domain weighted prevalence estimate and the listed model-level tests. It does not justify causal conclusions. General health-insurance coverage should not be described as dental-insurance coverage.

The regression output has limited design degrees of freedom. The outcome event coding, domain variable coding and exact plan used for each output procedure remain verification items. The results should be regarded as a documented analysis of saved SPSS output, not as a fully independently reproduced analysis.
