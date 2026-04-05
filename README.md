Project Overview
This project analyzes clinical data to identify key risk factors associated with heart disease using statistical techniques in SAS. The goal is to uncover meaningful patterns and support data-driven healthcare insights.

Dataset
Source: UCI Heart Disease Dataset
Total Observations: 920
Variables: 16 clinical attributes including age, cholesterol, blood pressure, and heart rate

Methodology
Data Import and Cleaning
Handling Missing Values (Mean Imputation)
Feature Engineering (Age Group Categorization)
Exploratory Data Analysis (EDA)
Statistical Testing (Chi-Square Test)
Logistic Regression Modeling
Correlation Analysis

 Key Analysis Performed
1.Descriptive Analysis
Summary statistics (mean, std, min, max)
Frequency distribution of categorical variables
2.Inferential Analysis
Chi-square test showed a significant relationship between age group and heart disease (p < 0.0001)
3.Logistic Regression
Identified important predictors:
Age
Cholesterol
Maximum Heart Rate (thalach)
ST Depression (oldpeak)
Model performance: ~81.6% concordance (good predictive ability)
4.Correlation Analysis
Age positively correlated with heart disease
Cholesterol showed negative correlation
Blood pressure had weak correlation

Key Insights
Higher age groups have a significantly higher risk of heart disease
Cholesterol and heart rate are strong indicators
ST depression (oldpeak) is a major contributing factor
Gender-based differences observed in stratified analysis
🛠️ Tools & Technologies
SAS (Data Processing & Statistical Analysis)
Statistical Methods: Logistic Regression, Chi-Square, Correlation
