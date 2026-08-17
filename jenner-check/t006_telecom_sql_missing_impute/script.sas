/* Adapted from "Telecom Company _ SAS.sas" (Sara-Khosravi/SAS-projects).
   The PROC SQL missing-value imputation (COALESCE with MEAN/MEDIAN, then
   ALTER TABLE ... DROP) and the PROC UNIVARIATE / PROC MEANS / PROC FREQ
   descriptive block that follows are copied unmodified. Source read
   SaraNWF from a fixed-width file via a local LIBNAME; here a small inline
   DATALINES step builds SaraNWF with the same Age/Sales/GoodCredit/
   Province/DealerType/DeactReason/RatePlan columns, including a few
   missing Age/Sales values so COALESCE has something to do. */

DATA SaraNWF;
INPUT Acctno $ Age Sales GoodCredit Province $ DealerType $ DeactReason $ RatePlan;
DATALINES;
ACC0001 34 1234.56 1 ON DL NONPAY   12
ACC0002 45 .       1 BC DL .        15
ACC0003 .  987.65  0 AB AG VOLUNTAR 12
ACC0004 51 3456.78 1 ON AG .        20
ACC0005 38 456.00  0 QC DL FRAUD    15
ACC0006 62 5678.90 1 ON DL .        12
ACC0007 27 789.12  0 BC AG NONPAY   20
ACC0008 41 .       1 MB DL .        12
ACC0009 33 2222.22 1 ON AG VOLUNTAR 15
ACC0010 55 3333.33 0 AB DL .        20
;
RUN;

PROC SQL;
CREATE TABLE SARA_NWF AS
SELECT * ,
	COALESCE(Age,mean(Age)) as N_Age,
	COALESCE(Sales,median(Sales)) AS N_Sales
FROM SaraNWF
;
ALTER TABLE SARA_NWF
DROP Age,Sales
;
QUIT;
PROC PRINT DATA = SARA_NWF;RUN;

PROC MEANS DATA = SARA_NWF;RUN;
PROC UNIVARIATE DATA = SARA_NWF;RUN;

proc means data = SARA_NWF n mean max min range median clm alpha=0.05 std fw=8;
   var N_Sales N_Age;
   title 'Summary of Sales';
run;

PROC FREQ DATA = SARA_NWF;
TABLE GoodCredit Province DealerType DeactReason RatePlan;
RUN;
