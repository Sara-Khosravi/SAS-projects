/* Adapted from "SARA_MACRO_ DATA ANALYSIS.sas" (Sara-Khosravi/SAS-projects).
   That file is a pure macro library with no caller in the repo. The macro
   definition below (%SARA_ANOVA_CAT_NUM) is copied verbatim; this bundle
   adds a small caller with mock data so the macro's PROC ANOVA + Scheffe
   test actually runs. Source scripts invoked it as, e.g.:
     %SARA_ANOVA_CAT_NUM (DSN = SARA.BlackFriday_C, CLASS = Age, VAR = Purchase); */

*Macro ANOVA TEST FOR Continouse Vs. Categorical;
*.....................................................;
%MACRO SARA_ANOVA_CAT_NUM (DSN = ,CLASS = , VAR = );
PROC ANOVA DATA = &DSN. plots(maxpoints=none);
 CLASS &CLASS.;
 MODEL &VAR. = &CLASS.;
 MEANS &CLASS./Scheffe;/*we can consider that at least two group means are statistically signicant from each other if p-value is less than 0.05. So far, the ANOVA only tells you all group means are not statistically significant equal. It does not tell you where the difference lies. For further multiple comparison, we still need Scheffe's or Tukey test.*/
 TITLE "ANOVA TEST FOR &VAR. VS. &CLASS.";
RUN;
QUIT;
%MEND SARA_ANOVA_CAT_NUM;

DATA CUSTOMERS;
INPUT Occupation Purchase;
DATALINES;
1 8370
1 15200
1 1422
2 7969
3 15227
4 19215
4 15854
5 15665
1 5378
2 13055
3 9800
5 11200
2 8700
4 16400
1 6100
;
RUN;

%SARA_ANOVA_CAT_NUM (DSN = CUSTOMERS, CLASS = Occupation, VAR = Purchase);
