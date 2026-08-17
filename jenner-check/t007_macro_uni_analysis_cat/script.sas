/* Adapted from "SARA_MACRO_ DATA ANALYSIS.sas" (Sara-Khosravi/SAS-projects).
   That file is a pure macro library with no caller in the repo. The macro
   definition below (%SARA_UNI_ANALYSIS_CAT) is copied verbatim; this bundle
   adds a small caller with mock data so the macro's PROC FREQ + PROC SGPLOT
   VBAR actually run. Source scripts invoked it as, e.g.:
     %SARA_UNI_ANALYSIS_CAT(SARA.BlackFriday, Age)
   The macro's third PROC (GCHART PIE3D) is a legacy graphics procedure not
   exercised here; PROC FREQ and PROC SGPLOT VBAR are its data-bearing steps. */

*EDA-1-2)CATEGORICAL VARIABLES:
--------------------------------;
%MACRO SARA_UNI_ANALYSIS_CAT(DATA,VAR);
 TITLE "THIS IS FREQUENCY OF &VAR FOR &DATA";
  PROC FREQ DATA=&DATA;
  TABLE &VAR;
 RUN;

TITLE "THIS IS VERTICAL BARCHART OF &VAR FOR &DATA";
PROC SGPLOT DATA = &DATA;
 VBAR &VAR;
    STYLEATTRS
    BACKCOLOR=DARKGREY
    WALLCOLOR=TAN
     ;
 RUN;
%MEND;

DATA CUSTOMERS;
INPUT City_Category $ Occupation;
DATALINES;
A 10
A 10
B 7
C 20
A 15
B 7
A 1
C 12
B 20
A 10
C 12
B 7
;
RUN;

%SARA_UNI_ANALYSIS_CAT(CUSTOMERS, City_Category)
