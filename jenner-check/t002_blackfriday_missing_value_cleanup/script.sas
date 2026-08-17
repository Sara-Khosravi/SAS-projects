/* Adapted from "SARA KHOSRAVI- BLACK FRIDAY- SAS.sas" (Sara-Khosravi/SAS-projects).
   Source built SARA.BlackFriday via PROC IMPORT from a Windows CSV path
   (C:\Sara\Data SCIENCE\SAS-SPB\Black Friday\train.csv) through a LIBNAME to
   local disk. Here that import is replaced with an inline DATALINES step
   producing the same columns (User_ID, Product_ID, Gender, Age, Occupation,
   City_Category, Stay_In_Current_City_Years, Marital_Status,
   Product_Category_1/2/3, Purchase) that the rest of the script reads. The
   missing-value handling (PROC FORMAT $MISSFMT/MISSFMT, the missing-value
   PROC FREQ, and METHOD2's numeric fill of Product_Category_2/3) is copied
   unmodified from the source. */

DATA BlackFriday;
INPUT User_ID Product_ID $ Gender $ Age $ Occupation City_Category $
      Stay_In_Current_City_Years $ Marital_Status Product_Category_1
      Product_Category_2 Product_Category_3 Purchase;
DATALINES;
1000001 P00069042 F 0-17  10 A 2  0 3  .  .  8370
1000001 P00248942 F 0-17  10 A 2  0 1  6  14 15200
1000001 P00087842 F 0-17  10 A 2  0 12 .  .  1422
1000002 P00285442 M 55+   16 C 4+ 0 8  .  .  7969
1000003 P00193542 M 26-35 15 A 3  0 1  2  .  15227
1000004 P00184942 M 46-50 7  B 2  1 1  8  17 19215
1000004 P00346142 M 46-50 7  B 2  1 1  15 16 15854
1000005 P0097242X M 26-35 20 A 1  1 8  .  .  15665
1000006 P00274942 F 26-35 9  A 1  0 5  .  .  5378
1000007 P00364942 F 36-45 1  B 4+ 1 1  2  .  13055
;
RUN;

TITLE "Null Values in all variables";
/* CREATE A FORMAT TO GROUP MISSING AND NONMISSING */
PROC FORMAT;
 VALUE $MISSFMT ' '='MISSING' OTHER='NOT MISSING';
 VALUE  MISSFMT  . ='MISSING' OTHER='NOT MISSING';
RUN;

PROC FREQ DATA= BlackFriday;
FORMAT _CHAR_ $MISSFMT.; /* APPLY FORMAT FOR THE DURATION OF THIS PROC */
TABLES _CHAR_ / MISSING MISSPRINT NOCUM ;
FORMAT _NUMERIC_ MISSFMT.;
TABLES _NUMERIC_ / MISSING MISSPRINT NOCUM;
RUN;

*METHOD2: ;
*--------;
DATA BFC;
SET  BlackFriday;
If product_Category_2 = . then product_category_2=8 ;
If product_Category_3 = . then product_category_3=16 ;
RUN;
PROC PRINT DATA = BFC (OBS=10);
RUN;

PROC MEANS DATA = BFC N NMISS MIN MEAN MEDIAN STD MAX MAXDEC=2;
VAR Product_Category_2 Product_Category_3 Purchase;
RUN;
TITLE;
