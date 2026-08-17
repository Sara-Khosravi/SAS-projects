/* Adapted from "SARA_MACRO_ DATA ANALYSIS.sas" (Sara-Khosravi/SAS-projects).
   That file is a pure macro library with no caller in the repo. The macro
   definition below (%SARA_CHSQUARE_CAT_CAT) is copied from the source with
   one fix: the source's final "ods graphics off" statement is missing its
   terminating semicolon (a typo in the original, reproducible as a parse
   error against a semicolon-terminated statement grammar); it's added here.
   Everything else, including the macro's logic, is unchanged. This bundle
   adds a small caller with mock data so the macro's PROC FREQ chi-square
   test actually runs. Source scripts referenced it for pairs like
   Province Vs. GoodCredit. */

*Macro for RELATION BETWEEN Categorical Vs. Categorical;
*..................................................;
%MACRO SARA_CHSQUARE_CAT_CAT (DSN = ,VAR1= , VAR2= );
ods graphics on;
proc freq data=&DSN;
TITLE "RELATIONSHIP BETWEEN &VAR1 AND &VAR2";
tables (&VAR1.)*(&VAR2) / chisq
plots=(freqplot(twoway=grouphorizontal
scale=percent));
run;
ods graphics off;
%MEND SARA_CHSQUARE_CAT_CAT;

DATA CUSTOMERS;
INPUT Province $ GoodCredit;
DATALINES;
ON 1
ON 1
BC 1
AB 0
QC 0
ON 1
BC 0
MB 1
ON 1
AB 0
ON 0
QC 1
;
RUN;

%SARA_CHSQUARE_CAT_CAT (DSN = CUSTOMERS, VAR1 = Province, VAR2 = GoodCredit);
