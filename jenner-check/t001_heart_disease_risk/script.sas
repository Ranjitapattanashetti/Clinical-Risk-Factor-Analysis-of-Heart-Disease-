/* Load the UCI heart-disease sample inline so the analysis runs standalone.
   Same columns/types PROC IMPORT produced from heart_disease_uci.csv;
   blank cells stay missing so the mean-imputation step below is exercised. */
data heart_disease;
  infile datalines dsd truncover;
  length sex $6 dataset $13 cp $16 fbs $5 restecg $16 exang $5 slope $11 thal $17;
  input id age sex $ dataset $ cp $ trestbps chol fbs $ restecg $ thalch
        exang $ oldpeak slope $ ca thal $ num;
datalines;
1,63,Male,Cleveland,typical angina,145,233,TRUE,lv hypertrophy,150,FALSE,2.3,downsloping,0,fixed defect,0
2,67,Male,Cleveland,asymptomatic,160,286,FALSE,lv hypertrophy,108,TRUE,1.5,flat,3,normal,2
3,67,Male,Cleveland,asymptomatic,120,229,FALSE,lv hypertrophy,129,TRUE,2.6,flat,2,reversable defect,1
4,37,Male,Cleveland,non-anginal,130,250,FALSE,normal,187,FALSE,3.5,downsloping,0,normal,0
5,41,Female,Cleveland,atypical angina,130,204,FALSE,lv hypertrophy,172,FALSE,1.4,upsloping,0,normal,0
6,56,Male,Cleveland,atypical angina,120,236,FALSE,normal,178,FALSE,0.8,upsloping,0,normal,0
7,62,Female,Cleveland,asymptomatic,140,268,FALSE,lv hypertrophy,160,FALSE,3.6,downsloping,2,normal,3
8,57,Female,Cleveland,asymptomatic,120,354,FALSE,normal,163,TRUE,0.6,upsloping,0,normal,0
9,63,Male,Cleveland,asymptomatic,130,254,FALSE,lv hypertrophy,147,FALSE,1.4,flat,1,reversable defect,2
10,53,Male,Cleveland,asymptomatic,140,203,TRUE,lv hypertrophy,155,TRUE,3.1,downsloping,0,reversable defect,1
11,57,Male,Cleveland,asymptomatic,140,192,FALSE,normal,148,FALSE,0.4,flat,0,fixed defect,0
12,56,Female,Cleveland,atypical angina,140,294,FALSE,lv hypertrophy,153,FALSE,1.3,flat,0,normal,0
13,56,Male,Cleveland,non-anginal,130,256,TRUE,lv hypertrophy,142,TRUE,0.6,flat,1,fixed defect,2
14,44,Male,Cleveland,atypical angina,120,263,FALSE,normal,173,FALSE,0,upsloping,0,reversable defect,0
15,52,Male,Cleveland,non-anginal,172,199,TRUE,normal,162,FALSE,0.5,upsloping,0,reversable defect,0
16,57,Male,Cleveland,non-anginal,150,168,FALSE,normal,174,FALSE,1.6,upsloping,0,normal,0
17,48,Male,Cleveland,atypical angina,110,229,FALSE,normal,168,FALSE,1,downsloping,0,reversable defect,1
18,54,Male,Cleveland,asymptomatic,140,239,FALSE,normal,160,FALSE,1.2,upsloping,0,normal,0
19,48,Female,Cleveland,non-anginal,130,275,FALSE,normal,139,FALSE,0.2,upsloping,0,normal,0
20,49,Male,Cleveland,atypical angina,130,266,FALSE,normal,171,FALSE,0.6,upsloping,0,normal,0
21,64,Male,Cleveland,typical angina,110,211,FALSE,lv hypertrophy,144,TRUE,1.8,flat,0,normal,0
22,58,Female,Cleveland,typical angina,150,283,TRUE,lv hypertrophy,162,FALSE,1,upsloping,0,normal,0
23,58,Male,Cleveland,atypical angina,120,284,FALSE,lv hypertrophy,160,FALSE,1.8,flat,0,normal,1
24,58,Male,Cleveland,non-anginal,132,224,FALSE,lv hypertrophy,173,FALSE,3.2,upsloping,2,reversable defect,3
25,60,Male,Cleveland,asymptomatic,130,206,FALSE,lv hypertrophy,132,TRUE,2.4,flat,2,reversable defect,4
260,57,Male,Cleveland,atypical angina,124,261,FALSE,normal,141,FALSE,0.3,upsloping,0,reversable defect,1
280,58,Female,Cleveland,asymptomatic,130,197,FALSE,normal,131,FALSE,0.6,flat,0,normal,0
310,32,Male,Hungary,atypical angina,110,225,FALSE,normal,184,FALSE,0,,,,0
340,39,Male,Hungary,non-anginal,120,339,FALSE,normal,170,FALSE,0,,,,0
370,43,Male,Hungary,atypical angina,142,207,FALSE,normal,138,FALSE,0,,,,0
390,47,Female,Hungary,non-anginal,130,,FALSE,normal,145,FALSE,2,flat,,,0
400,48,Female,Hungary,asymptomatic,150,227,FALSE,normal,130,TRUE,1,flat,,,0
420,51,Female,Hungary,atypical angina,160,194,FALSE,normal,170,FALSE,0,,,,0
450,54,Female,Hungary,atypical angina,160,312,FALSE,normal,130,FALSE,0,,,,0
480,58,Male,Hungary,non-anginal,140,179,FALSE,normal,160,FALSE,0,,,,0
500,38,Male,Hungary,asymptomatic,92,117,FALSE,normal,134,TRUE,2.5,flat,,,1
550,55,Male,Hungary,asymptomatic,140,268,FALSE,normal,128,TRUE,1.5,flat,,,1
600,35,Male,Switzerland,asymptomatic,,0,,normal,130,TRUE,,,,reversable defect,3
650,55,Male,Switzerland,asymptomatic,115,0,,normal,155,FALSE,0.1,flat,,,1
700,63,Male,Switzerland,asymptomatic,150,0,,st-t abnormality,154,FALSE,3.7,upsloping,,,3
750,55,Male,VA Long Beach,non-anginal,,228,FALSE,st-t abnormality,,,,,,,3
800,64,Female,VA Long Beach,asymptomatic,142,276,FALSE,normal,140,TRUE,1,flat,,reversable defect,1
850,48,Male,VA Long Beach,asymptomatic,,272,FALSE,st-t abnormality,,,,,,,0
900,60,Male,VA Long Beach,asymptomatic,130,186,TRUE,lv hypertrophy,140,TRUE,0.5,flat,,,1
920,62,Male,VA Long Beach,atypical angina,120,254,FALSE,lv hypertrophy,93,TRUE,0,,,,1
;
run;

proc contents data=heart_disease;
run;

/* Checking for missing values */
proc means data=heart_disease n nmiss;
run;

/* Replacing missing values wit Mean */
proc stdize data=heart_disease reponly method=mean out=cleaned_data;
var trestbps chol thalch oldpeak ca;
run;

/* Summary of the data */
proc means data=cleaned_data n mean std min max;
run;

/* Frequecy Table of the Data */
proc freq data=cleaned_data;
tables sex*restecg/chisq;
run;

data age_Group;
length age_grp $6.;
set cleaned_data;

if age<=40 then age_grp="Low";
else if age<=60 then age_grp="Middle";
else if age>=60 then age_grp="High";
run;

data final;
set age_Group;

if num=0 then target=0;
else target=1;
run;

/* Relation between age group and Heart Disease Diagnosis Result */
proc freq data=final;
tables age_grp*target/chisq;
run;

/* Logistic Regression Analysis of Heart Disease Risk Factors */
proc logistic data=final;
model target(event='1') = age trestbps chol thalch oldpeak;
run;

data final2;
set final;
if sex="Female" then sex_num=0;
else if sex="Male" then sex_num=1;
run;

/* Multivariate Analysis */
proc logistic data=final2;
model target = age sex_num trestbps chol;
run;

/* Sorting data by sex */
proc sort data=final2;
by sex;
run;

/* Stratified Analysis-tratified Analysis */
proc freq data=final2;
tables age_grp*target;
by sex;
run;

/* Compare cholesterol in Disease vs No disease */
proc sgplot data=final;
vbox chol / category=target;
run;

/* Trend Analysis (Age Effect) */
proc freq data=final;
tables age_grp*target / trend;
run;

/* Correlation with Target */
proc corr data=final;
var age chol trestbps;
with target;
run;


