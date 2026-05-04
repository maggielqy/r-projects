# Simulation and Power Analysis

This R script explores simulations and power analysis in statistical modeling.

## Overview
The script simulates data with known parameters and examines how well linear regression models recover those parameters under different conditions. It also performs power analysis to determine the probability of detecting effects.

## Key Sections
- **Data Simulation**: Generates synthetic data with categorical and continuous predictors, interaction, and error.
- **Model Fitting**: Fits linear models with interactions.
- **Parameter Recovery**: Tests how sample size, error variance, and effect size affect coefficient estimation.
- **Power Analysis**: Simulates multiple datasets to calculate statistical power for different effects.
- **Sample Size Calculation**: Finds minimal sample size for desired power levels.

## Dependencies
- Base R (lm, rnorm, etc.)

## Outputs
- Model summaries
- Power estimates for intercept, predA, predB, and interaction terms
- Minimal sample size for specified power thresholds