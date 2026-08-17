/* Adapted from "SARA_MACRO_ DATA ANALYSIS.sas" (Sara-Khosravi/SAS-projects).
   That file is a pure macro library with no caller in the repo. The macro
   definition below (%SARA_AGG_CAT_NUM) is copied verbatim; this bundle adds
   a small caller with mock data so the macro's PROC MEANS logic actually
   runs. Source scripts invoked it as, e.g.:
     %SARA_AGG_CAT_NUM (DSN = SARA_NWF, CLASS = Province, VAR = N_Age); */

*Macro for RELATION BETWEEN Continouse Vs. Categorical;
*.....................................................;
%MACRO SARA_AGG_CAT_NUM (DSN = ,CLASS = , VAR = );* equal sign after argument is optional;
PROC MEANS DATA = &DSN. MAXDEC= 2 ;
TITLE " RELATION BETWEEN &VAR. AND &CLASS.";
CLASS &CLASS. ;
VAR &VAR.;
OUTPUT OUT = OUT_&CLASS._&VAR. MIN = MEAN = STD = MAX = /AUTONAME ;
RUN;
%MEND SARA_AGG_CAT_NUM;

DATA CUSTOMERS;
INPUT Province $ Age Sales;
DATALINES;
ON 34 1234.56
ON 45 2345.10
BC 29 987.65
AB 51 3456.78
QC 38 456.00
ON 62 5678.90
BC 27 789.12
MB 41 1000.00
ON 33 2222.22
AB 55 3333.33
;
RUN;

%SARA_AGG_CAT_NUM (DSN = CUSTOMERS, CLASS = Province, VAR = Age);
%SARA_AGG_CAT_NUM (DSN = CUSTOMERS, CLASS = Province, VAR = Sales);

PROC PRINT DATA = OUT_Province_Age; RUN;
PROC PRINT DATA = OUT_Province_Sales; RUN;
