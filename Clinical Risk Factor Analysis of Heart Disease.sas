proc import datafile="/home/u64396252/Clinical Risk Factor Analysis of Heart Disease Using SAS/heart_disease_uci.csv"
dbms=csv
out=heart_disease
replace;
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


