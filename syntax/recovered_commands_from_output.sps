* NHANES Dental Access Analysis
* Recovered SPSS command excerpts from the SPSS OUTPUT.docx report.
* These are command excerpts recorded in the output, NOT the complete original
* .sps syntax file. They do not include the full data-preparation workflow.
* File paths below are placeholders; update them for your computer.
* Review before running. The analysis output, not this file, remains the record
* of the results previously generated.

* ---------------------------------------------------------------------------.
* 1. FREQUENCIES: cleaned unmet dental care variable
* Recorded in OUTPUT.docx (16-Dec-2026).
* ---------------------------------------------------------------------------.

FREQUENCIES
 VARIABLES=UNMET_CLEAN.

* ---------------------------------------------------------------------------.
* 2. COMPLEX SAMPLES LOGISTIC REGRESSION
* Recorded in OUTPUT.docx (16-Dec-2026).
* Dependent variable: UNMET_CLEAN (0 = no unmet care; 1 = unmet care).
* Saved SPSS output labels No unmet dental care as the dependent response
* category and Unmet dental care as the reference category. The reported
* coefficients therefore describe the no-unmet versus unmet contrast.
* Predictors: education, insurance, sex, age, and income-to-poverty ratio.
* Current dataset Variable View: AGE30PLUS (0 = below 30; 1 = 30+).
* The original AGE30PL text was a syntax typo. The user corrected it to
* AGE30PLUS (0 = below 30; 1 = 30+) and confirmed the Complex Samples
* procedures were rerun with the saved plan; reported estimates were unchanged.
* ---------------------------------------------------------------------------.

CSLOGISTIC UNMET_CLEAN(HIGH) BY DMDEDUC2 HIQ011 RIAGENDR
 WITH RIDAGEYR INDFMPIR
 /PLAN FILE='C:\PATH\TO\Dental_NHANES_Plan.csaplan'
 /DOMAIN VARIABLE=AGE30PLUS US(1.00)
 /MODEL DMDEDUC2 HIQ011 RIAGENDR RIDAGEYR INDFMPIR
 /INTERCEPT INCLUDE=YES
 SHOW=YES
 /TEST TYPE=F
 PADJUST=LSD
 /MISSING CLASSMISSING=EXCLUDE
 /CRITERIA MXITER=100 MXSTEP=5.

* ---------------------------------------------------------------------------.
* 3. COMPLEX SAMPLES GENERAL LINEAR MODEL
* Recorded in OUTPUT.docx (15-Dec-2026).
* Income-to-poverty ratio by unmet dental care; domain: AGE30PLUS = 1 (30 and above).
* ---------------------------------------------------------------------------.

CSGLM INDFMPIR BY UNMET_CLEAN
 /PLAN FILE='C:\PATH\TO\Dental_NHANES_Plan.csaplan'
 /DOMAIN VARIABLE=AGE30PLUS US(1.00)
 /MODEL UNMET_CLEAN
 /INTERCEPT INCLUDE=YES
 SHOW=YES
 /STATISTICS PARAMETER SE CINTERVAL TTEST
 /PRINT SUMMARY VARIABLEINFO.

* ---------------------------------------------------------------------------.
* 4. ADDITIONAL COMPLEX SAMPLES GENERAL LINEAR MODEL EXCERPT
* Recorded in OUTPUT.docx (15-Dec-2026).
* Income-to-poverty ratio by OHQ770; domain: AGE30PLUS = 1 (30 and above).
* ---------------------------------------------------------------------------.

CSGLM INDFMPIR BY OHQ770
 /PLAN FILE='C:\PATH\TO\Dental_NHANES_Plan.csaplan'
 /DOMAIN VARIABLE=AGE30PLUS US(1.00)
 /MODEL OHQ770.

* End of recovered command excerpts.
