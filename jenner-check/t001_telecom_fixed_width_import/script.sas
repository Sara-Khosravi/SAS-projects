/* Adapted from "Telecom Company _ SAS.sas" (Sara-Khosravi/SAS-projects).
   Source used the fixed-width INFILE/INPUT layout below, unchanged, against
   a Windows path (C:\Sara\Data SCIENCE\Advance SAS\My Project\New_Wireless_Fixed.txt)
   via a LIBNAME to local disk. Here INFILE is swapped for inline DATALINES
   built to the exact same column layout: Acctno $ 1-13, Actdt @26
   (MMDDYY10.), Deactdt, DeactReason $ 41-48, GoodCredit 53-54,
   RatePlan 62-63, DealerType $ 65-66, Age 74-75, Province $ 80-81,
   Sales DOLLAR11.2. The INPUT statement, formats, and downstream PROC
   steps are otherwise exactly as written. */

TITLE " TABLE: New_Wireless_Fixed ";
DATA NWF;
INFILE DATALINES TRUNCOVER;
INPUT Acctno $ 1-13
      Actdt @26
      Deactdt
      DeactReason $ 41-48
      GoodCredit 53-54
      RatePlan 62-63
      DealerType $ 65-66
      Age 74-75
      Province $ 80-81
      Sales DOLLAR11.2 ;
informat Actdt Deactdt MMDDYY10.;
format   Actdt Deactdt MMDDYY10.;
FORMAT   Sales DOLLAR11.2;
DATALINES;
ACC0000001               01/15/2019     NONPAY       1       12 DL       34    ON    $1,234.56
ACC0000002               03/22/2019                  1       15 DL       45    BC    $2,345.10
ACC0000003               05/02/2019     VOLUNTAR     0       12 AG       29    AB    $987.65
ACC0000004               07/18/2019                  1       20 AG       51    ON    $3,456.78
ACC0000005               09/09/2019     FRAUD        0       15 DL       38    QC    $456.00
ACC0000006               11/11/2019                  1       12 DL       62    ON    $5,678.90
ACC0000007               01/25/2020     NONPAY       0       20 AG       27    BC    $789.12
ACC0000008               02/29/2020                  1       12 DL       41    MB    $1,000.00
ACC0000009               04/14/2020     VOLUNTAR     1       15 AG       33    ON    $2,222.22
ACC0000010               06/06/2020                  0       20 DL       55    AB    $3,333.33
ACC0000011               08/08/2020     NONPAY       1       12 AG       47    ON    $654.32
ACC0000012               10/10/2020                  1       15 DL       24    QC    $4,444.44
;
RUN;

Title 'Summary of New_Wireless_Fixed';
proc means data = NWF  n NMISS  mean max min range median clm alpha=0.05 std fw=8;
run;

PROC SORT DATA = NWF OUT = SaraNWF NODUPKEY;
BY Acctno;
RUN;

PROC PRINT DATA = SaraNWF noobs; RUN;

PROC CONTENTS DATA = NWF;
RUN;

PROC FREQ DATA = SaraNWF;
TABLE GoodCredit Province DealerType DeactReason RatePlan;
RUN;
TITLE;
