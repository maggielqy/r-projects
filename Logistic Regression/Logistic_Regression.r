
# Clear workspace
rm(list = ls())

# Load required packages
require(carData)
require(dplyr)
require(lme4)
require(ggplot2)


# Load and explore the Arrests dataset
data("Arrests")
str(Arrests)
head(Arrests)

# a) Build a simple logistic regression model
mRel = glm(released ~ colour + age + year, family = binomial, data = Arrests)

# b) Summary of the model
summary(mRel)
# Intercept corresponds to the log-odds when all predictors are zero

# c) Interpretation of age effect
# Older offenders are more likely to be released (positive coefficient for age)

# d) Calculate expected release status on logit scale
# For Jeffrey L. (2001, 52, white)
year = 2001
age = 52
colourWhite = 1  # Assuming colour is coded as 0/1 for white
logit1 = coef(mRel)[1] + coef(mRel)["year"]*year + coef(mRel)["age"]*age + coef(mRel)["colourWhite"]*colourWhite

# For Snoop D. (1994, 23, black)
year = 1994
age = 23
colourWhite = 0
logit2 = coef(mRel)[1] + coef(mRel)["year"]*year + coef(mRel)["age"]*age + coef(mRel)["colourWhite"]*colourWhite

# e) Transform to probability scale
prob1 = exp(logit1) / (1 + exp(logit1))
prob2 = exp(logit2) / (1 + exp(logit2))
# Jeffrey L. has higher probability of release


# Load additional packages
require(tidyr)
require(geepack)

# Load and explore the respiratory dataset
data("respiratory")
str(respiratory)
head(respiratory)

# a) Simple logistic regression model
glm_model = glm(outcome ~ treat, data = respiratory, family = binomial())

# b) Model with baseline, visit, and interaction
glm2 = glm(outcome ~ baseline + treat * visit, data = respiratory, family = binomial())

# c) Summary and interpretation
summary(glm2)
# Active treatment enhances respiratory status (negative coefficient for treat indicates better outcome for active treatment)
# Effect increases over time (interaction term)

# d) Mixed effect model with random effects
glm3 = glmer(outcome ~ baseline + treat * visit + (1 + treat * visit | id) + (1 | visit), data = respiratory, family = binomial())
summary(glm3)

# e) Compare models
# The mixed effect model accounts for correlation within subjects and visits, providing more accurate estimates


