# Pricing-Analytics-Project
Performed regression-based pricing analysis in R to evaluate the impact of price, SKU, and customer segment on sales volume. Applied VIF diagnostics, confidence interval estimation, and log-log modeling to measure demand elasticity and generate actionable insights for revenue optimization.

📊 Pricing Analytics Project
Overview

This project performs regression-based pricing analysis using R to evaluate how product price, SKU category, and customer segment influence sales volume. The objective is to quantify demand sensitivity and support data-driven pricing decisions.

Problem Statement

Understanding price elasticity is critical for revenue optimization. This project analyzes historical pricing data to determine how changes in price affect quantity sold across different product segments and SKUs.

Tools & Technologies

R

tidyverse (dplyr, ggplot2, readr)

broom

olsrr

Linear Regression Modeling

Statistical Diagnostics

Methodology

Data preprocessing and categorical encoding (SKU, segment)

Multiple Linear Regression using lm()

Multicollinearity check using Variance Inflation Factor (VIF)

Residual diagnostics and assumption validation

Coefficient estimation with 95% confidence intervals

Price elasticity calculation

Log-log regression modeling for elasticity interpretation

Key Analysis

Evaluated impact of price, SKU, and segment on sales volume

Identified statistically significant predictors

Computed demand elasticity to measure responsiveness

Compared linear and log-log models for interpretability

Visualization

Residual vs Fitted plots for diagnostic validation

Coefficient plot with 95% confidence intervals using ggplot2

Business Insights

Quantified price sensitivity across segments

Identified elasticity patterns to support strategic pricing

Enabled data-driven revenue optimization decisions

Project Structure

pricing-analytics/
│
├── pricing_data.csv
├── pricing_analysis.R
├── README.md

How to Run

Install required packages:

install.packages(c("tidyverse", "broom", "olsrr"))


Load dataset and execute the script:

source("pricing_analysis.R")

