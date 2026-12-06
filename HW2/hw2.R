# HW2 - PART 1

library(dplyr)

# 1번
high_mpg <- filter(mtcars, mpg >= 15)
low_mpg <- filter(mtcars, mpg < 15)

# 2번
summary(mtcars)
summary(high_mpg)
summary(low_mpg)

# 3번
apply(mtcars, 2, mean)
apply(mtcars, 2, sd)

apply(high_mpg, 2, mean)
apply(high_mpg, 2, sd)

apply(low_mpg, 2, mean)
apply(low_mpg, 2, sd)

# 4번
model1 <- lm(mpg ~ cyl, data = mtcars)
summary(model1)

# 5번
model2 <- lm(mpg ~ cyl, data = high_mpg)
summary(model2)

model3 <- lm(mpg ~ cyl, data = low_mpg)
summary(model3)

# 6번
model4 <- lm(mpg ~ cyl + gear, data = mtcars)
summary(model4)

# 7번
mtcars <- mutate(mtcars, gear_factor = as.factor(gear))
str(mtcars)

# 8번
model5 <- lm(mpg ~ cyl + gear_factor, data = mtcars)
summary(model5)


# HW2 - PART 2

S0 <- 100
T <- 30
sigma <- 0.1
r <- 0.04
N <- 10000

ST <- c()

for (i in 1:N) {
  S <- S0
  for (t in 1:T) {
    e <- rnorm(1)
    S <- S * exp((r - 0.5 * sigma^2) * (1/250) + sigma * sqrt(1/250) * e)
  }
  ST[i] <- S
}

mean(ST)
var(ST)
