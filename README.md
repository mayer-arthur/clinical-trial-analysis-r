# Veterans Administration Lung Cancer Trial: Survival Analysis in R

## Overview

This project presents a complete survival analysis of the Veterans Administration Lung Cancer Trial using R.

The goal is to evaluate survival differences between patients receiving a standard treatment and those receiving a test treatment, while demonstrating a reproducible workflow commonly used in clinical research and pharmaceutical biostatistics.

The analysis includes:

- Data exploration and cleaning
- Descriptive statistics
- Kaplan–Meier survival estimation
- Log-rank testing
- Cox proportional hazards regression
- Hazard ratio estimation
- Proportional hazards diagnostics
- Multivariable adjusted Cox regression
- Reproducible reporting with Quarto


## Research Question

The main research question is:

> Is survival different between patients receiving the standard treatment and patients receiving the test treatment?

A secondary objective is to determine whether the estimated treatment effect changes after adjusting for important patient characteristics.


## Dataset

The project uses the `veteran` dataset from the R `survival` package.

The dataset contains information on 137 patients with advanced lung cancer from a Veterans Administration clinical trial.

Variables include:

- Treatment group
- Survival time
- Event status
- Age
- Karnofsky performance score
- Cancer cell type
- Time since diagnosis
- Prior therapy


## Analysis Workflow

### 1. Data Preparation

The dataset is loaded, inspected, and prepared for analysis.

Raw variables are recoded and labeled to make the analysis easier to interpret.

Key variables include:

- Treatment group
- Survival event indicator
- Cancer cell type
- Prior therapy


### 2. Descriptive Analysis

Basic patient characteristics are summarized by treatment group.

This includes:

- Number of patients
- Number of deaths
- Mean and median age
- Karnofsky performance score
- Observed survival time

This step provides a clinical overview of the study population before survival modeling.


### 3. Kaplan–Meier Survival Analysis

Kaplan–Meier methods are used to estimate survival probabilities over time.

Separate survival curves are generated for:

- Standard treatment
- Test treatment

The curves allow visual comparison of survival between treatment groups.


### 4. Log-Rank Test

The log-rank test is used to formally compare the survival distributions of the two treatment groups.

The null hypothesis is:

**H₀: The survival distributions are the same in both treatment groups.**


### 5. Cox Proportional Hazards Model

An unadjusted Cox proportional hazards model is fitted to estimate the association between treatment and the hazard of death.

The main effect measure is the **hazard ratio**.

The model reports:

- Hazard ratio
- 95% confidence interval
- p-value


### 6. Proportional Hazards Diagnostics

The proportional hazards assumption is evaluated using Schoenfeld residuals.

This step is important because the Cox model assumes that the hazard ratio between groups remains approximately constant over time.


### 7. Adjusted Cox Model

A multivariable Cox model is fitted to estimate the treatment effect while adjusting for patient characteristics.

The adjusted model includes:

- Treatment group
- Age
- Karnofsky performance score
- Cancer cell type
- Time since diagnosis
- Prior therapy

This allows the treatment effect to be evaluated while accounting for important prognostic factors.


