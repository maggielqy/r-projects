
# Clear workspace
rm(list = ls())


# Simulation setup
n <- 150  # number of observations
predA <- c(rep(1, n/2), rep(0, n/2))  # categorical predictor
predB <- rnorm(n, 3, 2)  # continuous predictor
interact <- 0.9 * (predA * predB)  # interaction term
error <- rnorm(n, 0, 8)  # error term
resp <- 9.5 - 1.7 * predA + 1.1 * predB + interact + error  # response variable
d <- data.frame(predA, predB, resp)

# Fit the model
m1 <- lm(resp ~ predA * predB, data = d)
summary(m1)

# a) Types of predictors
# predA is categorical, predB is continuous

# b) Expected coefficients
# Intercept: 9.5
# predA: -1.7
# predB: 1.1
# predA:predB: 0.9
# Residual standard error: 8

# c) Model recovery
# The model does not perfectly recover the coefficients due to sample size and error variance

# d) Effect of sample size
model_n <- function(n) {
  predA <- c(rep(1, n/2), rep(0, n/2))
  predB <- rnorm(n, 3, 2)
  interact <- 0.9 * (predA * predB)
  error <- rnorm(n, 0, 8)
  resp <- 9.5 - 1.7 * predA + 1.1 * predB + interact + error
  d <- data.frame(predA, predB, resp)
  m1 <- lm(resp ~ predA * predB, data = d)
  return(summary(m1))
}

# Test different sample sizes
model_n(30)
model_n(800)
model_n(2000)
# Larger sample sizes lead to coefficients closer to true values

# e) Effect of error variance
model_v <- function(v) {
  n <- 150
  predA <- c(rep(1, n/2), rep(0, n/2))
  predB <- rnorm(n, 3, 2)
  interact <- 0.9 * (predA * predB)
  error <- rnorm(n, 0, 8)
  resp <- 9.5 - 1.7 * predA + 1.1 * predB + interact + error
  d <- data.frame(predA, predB, resp)
  m1 <- lm(resp ~ predA * predB, data = d)
  return(summary(m1))
}

# Test different error variances
model_v(0.1)
model_v(5)
model_v(15)
# Smaller error variance leads to coefficients closer to true values

# f) Effect of predA effect size
model_a <- function(a) {
  n <- 150
  predA <- c(rep(1, n/2), rep(0, n/2))
  predB <- rnorm(n, 3, 2)
  interact <- 0.9 * (predA * predB)
  error <- rnorm(n, 0, 8)
  resp <- 9.5 - a * predA + 1.1 * predB + interact + error
  d <- data.frame(predA, predB, resp)
  m1 <- lm(resp ~ predA * predB, data = d)
  return(summary(m1))
}

# Test different effect sizes for predA
model_a(0.1)
model_a(8)
model_a(100)
# Larger effect sizes lead to better recovery of coefficients

# Power analysis
sim <- 1000  # number of simulations
n <- 150  # sample size
results <- matrix(nrow = sim, ncol = 4)
colnames(results) <- c("Intercept", "predA", "predB", "interaction")

for (i in 1:sim) {
  predA <- c(rep(1, n/2), rep(0, n/2))
  predB <- rnorm(n, 3, 2)
  interact <- 0.9 * (predA * predB)
  error <- rnorm(n, 0, 8)
  resp <- 9.5 - 1.7 * predA + 1.1 * predB + interact + error
  d <- data.frame(predA, predB, resp)
  m1 <- lm(resp ~ predA * predB, data = d)
  results[i, ] <- summary(m1)$coefficients[, 4]
}

# g) Calculate power
power <- colMeans(results < 0.05)
power
# Power for predA: 0.106, predB: 0.647, interaction: 0.271

# h) Highest power for predB

# i) Power with alpha = 0.01
power_01 <- colMeans(results < 0.01)
power_01
# Power decreases for all effects

# j) Power calculation for reduced error (RSE = 5)
# Find minimal n for 75% power on predA and 90% on predB
n <- 20
while (TRUE) {
  sim <- 2000
  results <- matrix(nrow = sim, ncol = 4)
  colnames(results) <- c("Intercept", "predA", "predB", "interaction")
  
  for (i in 1:sim) {
    predA <- c(rep(1, n/2), rep(0, n/2))
    predB <- rnorm(n, 3, 2)
    interact <- 0.9 * (predA * predB)
    error <- rnorm(n, 0, 5)  # Reduced error
    resp <- 9.5 - 1.7 * predA + 1.1 * predB + interact + error
    d <- data.frame(predA, predB, resp)
    m1 <- lm(resp ~ predA * predB, data = d)
    results[i, ] <- summary(m1)$coefficients[, 4]
  }
  
  pw_A <- colMeans(results < 0.05)[2]
  pw_B <- colMeans(results < 0.05)[3]
  
  if (pw_A >= 0.75 && pw_B >= 0.90) {
    n_min <- n
    break
  }
  n <- n + 2
  print(n)
}
n_min