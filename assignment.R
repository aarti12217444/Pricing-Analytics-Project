install.packages(c("tidyverse", "broom", "olsrr"))

library(tidyverse)   # includes ggplot2, dplyr, readr
library(broom)       # regression tables
library(olsrr)       # multicollinearity (VIF)
data <- read.csv("C:/Users/asus/Downloads/pricing_data.csv")

# Convert categorical variables
data$sku <- as.factor(data$sku)
data$segment <- as.factor(data$segment)

glimpse(data)
model <- lm(quantity_sold ~ price + segment + sku, data = data)

summary(model)
ols_vif_tol(model)
plot(
  fitted(model),
  resid(model),
  pch = 19,
  col = "blue",
  xlab = "Fitted Values",
  ylab = "Residuals",
  main = "Residuals vs Fitted Values"
)
abline(h = 0, col = "red", lty = 2)
reg_table <- tidy(model, conf.int = TRUE)
reg_table
ggplot(reg_table, aes(x = term, y = estimate)) +
  geom_point(size = 3, color = "steelblue") +
  geom_errorbar(
    aes(ymin = conf.low, ymax = conf.high),
    width = 0.2
  ) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "red") +
  coord_flip() +
  labs(
    title = "Regression Coefficients with 95% Confidence Intervals",
    x = "Model Variables",
    y = "Coefficient Estimate"
  ) +
  theme_minimal()
avg_price <- mean(data$price)
avg_quantity <- mean(data$quantity_sold)

price_coef <- coef(model)["price"]

price_elasticity <- price_coef * (avg_price / avg_quantity)
price_elasticity
log_model <- lm(log(quantity_sold) ~ log(price) + segment + sku, data = data)
summary(log_model)
