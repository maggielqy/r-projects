# Regression with Interactions

This R script analyzes the effects of treatment on weight change in anorexia patients, focusing on interactions between time and treatment.

## Overview
- **Dataset**: Anorexia treatment data from MASS package
- **Analysis**: Transforms data to long format, visualizes weight changes, fits linear models with interactions, performs ANOVA and pairwise comparisons

## Key Analyses
- Data transformation and visualization
- Linear regression with categorical predictors and interactions
- F-tests for main effects and interactions
- Post-hoc pairwise comparisons

## Datasets Used
- `anorexia` from MASS: Weight before and after treatment for anorexia patients under different treatments

## Dependencies
- MASS
- dplyr
- tidyr
- ggplot2
- car
- emmeans

## Results
- Significant interaction between time and treatment
- FT treatment shows the most effective weight increase