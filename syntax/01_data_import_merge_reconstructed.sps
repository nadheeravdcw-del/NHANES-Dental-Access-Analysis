* NHANES Dental Access Analysis
* Section 1: Import and merge 2017-2018 NHANES questionnaire files.
* Reconstructed documentation script based on the project workflow.
* This is NOT the original SPSS syntax used to produce the reported analyses.
* Review and test in SPSS before treating this script as fully validated.

* IMPORTANT:
* 1. Change the folder path below to the folder containing the three XPT files.
* 2. Change the output folder paths to a location on your own computer.
* 3. Do not upload participant-level SAV files to the public GitHub repository.

* ---- 1. Import DEMO_J.XPT ----.
GET SAS DATA='C:\PATH\TO\NHANES\DEMO_J.XPT'.
SORT CASES BY SEQN.
SAVE OUTFILE='C:\PATH\TO\WORKING\DEMO_J.sav' /COMPRESSED.

* ---- 2. Import OHQ_J.XPT ----.
GET SAS DATA='C:\PATH\TO\NHANES\OHQ_J.XPT'.
SORT CASES BY SEQN.
SAVE OUTFILE='C:\PATH\TO\WORKING\OHQ_J.sav' /COMPRESSED.

* ---- 3. Import HIQ_J.XPT ----.
GET SAS DATA='C:\PATH\TO\NHANES\HIQ_J.XPT'.
SORT CASES BY SEQN.
SAVE OUTFILE='C:\PATH\TO\WORKING\HIQ_J.sav' /COMPRESSED.

* ---- 4. Merge questionnaire files with demographic data using SEQN ----.
* DEMO_J is the base file; OHQ_J and HIQ_J are matched by participant ID.
MATCH FILES
 /FILE='C:\PATH\TO\WORKING\DEMO_J.sav'
 /TABLE='C:\PATH\TO\WORKING\OHQ_J.sav'
 /TABLE='C:\PATH\TO\WORKING\HIQ_J.sav'
 /BY SEQN.
EXECUTE.

* ---- 5. Save merged working dataset ----.
SAVE OUTFILE='C:\PATH\TO\WORKING\Dental_Master.sav' /COMPRESSED.

* ---- 6. Basic merge checks ----.
DISPLAY DICTIONARY.
FREQUENCIES VARIABLES=RIDAGEYR RIAGENDR DMDEDUC2 INDFMPIR HIQ011
 OHQ770 OHQ620 OHQ640 OHQ680.

* End of Section 1.
