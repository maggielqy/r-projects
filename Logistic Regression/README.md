# Logistic Regression Exercises

This R script contains code on logistic regression and mixed effect models.

## Overview
- Analyzes the Arrests dataset to model the probability of release based on colour, age, and year using logistic regression.
- Works with the respiratory dataset to build logistic regression models, including mixed effect models for repeated measures.

## Datasets Used
- `Arrests` from the carData package: Data on police treatment of individuals arrested in Toronto for marijuana possession.
- `respiratory` from the lme4 package: Respiratory status of patients under different treatments over visits.

## Key Analyses
- Simple logistic regression
- Interpretation of coefficients
- Prediction on logit and probability scales
- Mixed effect logistic regression for repeated measures

## Dependencies
- carData
- dplyr
- lme4
- ggplot2
- tidyr
- geepack