
# Clear workspace
rm(list = ls())

# Load libraries
library(MASS)
library(dplyr)
library(tidyr)
library(ggplot2)
library(car)
library(emmeans)

# Exercise 3: Interaction of factors in linear regression

# Load and explore the anorexia dataset
data(anorexia)
str(anorexia)
head(anorexia)

# Transform data to long format
data_long <- anorexia %>%
  pivot_longer(c(Postwt, Prewt), names_to = "Time", values_to = "Weight") %>%
  mutate(Time = factor(Time, levels = c("Prewt", "Postwt")))
summary(data_long)
head(data_long)

# b) Plot boxplots for Weight by Time and Treat
ggplot(data = data_long, aes(Time, Weight)) +
  geom_boxplot() +
  facet_wrap(~ Treat)

# c) Pattern observed: FT treatment shows the most weight increase

# d) Build multiple regression model with Time, Treat, and interaction
lm_int <- lm(Weight ~ Time * Treat, data = data_long)

# e) Run F-tests for main effects and interaction
anova(lm_int)

# f) Results: Significant interaction between Time and Treat (p < 0.05)

# g) Pairwise comparisons using emmeans
emmeans(lm_int, pairwise ~ Time * Treat)

# h) Selected comparisons: Weight changes within each treatment
# FT shows significant weight increase (p = 0.0134)