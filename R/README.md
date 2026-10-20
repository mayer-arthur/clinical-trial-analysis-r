# Veterans Administration Lung Cancer Trial: Survival Analysis in R

## Project Overview

This project analyzes data from the Veterans Administration Lung Cancer Trial using survival analysis methods in R.

The main objective is to compare survival between the standard treatment and test treatment groups and evaluate whether treatment is associated with differences in mortality risk.

The analysis includes:

- Descriptive statistics
- Kaplan–Meier survival curves
- Log-rank test
- Cox proportional hazards regression
- Proportional hazards diagnostics
- Multivariable adjusted Cox regression


## Dataset

The analysis uses the `veteran` dataset from the R `survival` package.

The dataset contains information on 137 patients with advanced lung cancer and includes variables such as:

- Treatment group
- Survival time
- Event status
- Age
- Karnofsky performance score
- Cancer cell type
- Time since diagnosis
- Prior therapy


## Analysis Workflow

### Steps 1–3: Data Preparation

The clinical trial dataset is loaded and the variables are inspected, cleaned, and relabeled.

This includes preparing:

- Treatment groups
- Survival event status
- Cancer cell type
- Prior therapy


### Step 4: Descriptive Analysis

Basic patient characteristics are summarized by treatment group.

This represents the beginning of what is commonly referred to in pharmaceutical and clinical research as **baseline or descriptive analysis**.

Variables examined include:

- Sample size
- Number of deaths
- Age
- Karnofsky performance score
- Observed survival time


### Steps 5–7: Kaplan–Meier Survival Analysis

Kaplan–Meier methods are used to estimate survival probabilities over time for each treatment group.

The main question is:

> How does survival evolve over time in the standard treatment and test treatment groups?

Kaplan–Meier curves provide a visual comparison of survival between the two groups.


### Step 8: Log-Rank Test

The log-rank test formally compares the survival distributions of the two treatment groups.

The null hypothesis is:

**H₀: Survival is the same between the two treatment groups.**

A small p-value provides evidence that the survival experience differs between groups.


### Steps 9–10: Cox Proportional Hazards Regression

An unadjusted Cox proportional hazards model is fitted to estimate the association between treatment and the hazard of death.

The main effect measure is the **hazard ratio (HR)**.

The analysis reports:

- Hazard ratio
- 95% confidence interval
- p-value

The hazard ratio quantifies the relative hazard of death in the test treatment group compared with the standard treatment group.


### Step 11: Proportional Hazards Assumption

The proportional hazards assumption is evaluated using Schoenfeld residual-based diagnostics.

This step is important because the Cox model assumes that the hazard ratio between treatment groups remains approximately constant over time.

Model assumptions should be evaluated before interpreting the Cox regression results.


### Step 12: Adjusted Cox Model

A multivariable Cox proportional hazards model is fitted to obtain a more realistic estimate of the treatment effect while accounting for important patient characteristics.

The adjusted model includes:

- Treatment group
- Age
- Karnofsky performance score
- Cancer cell type
- Time since diagnosis
- Prior therapy

This allows the treatment effect to be evaluated while controlling for potential prognostic factors.


## Statistical Methods

The main statistical methods used in this project are:

1. Descriptive statistics
2. Kaplan–Meier estimation
3. Log-rank testing
4. Cox proportional hazards regression
5. Proportional hazards diagnostics
6. Multivariable survival modeling


## Software

The analysis was performed using:

- R
- `survival` package


## Project Goal

This project demonstrates a reproducible clinical trial survival analysis workflow in R.

It is intended as a portfolio project highlighting skills relevant to:

- Biostatistics
- Clinical trials
- Pharmaceutical statistics
- Survival analysis
- Clinical research