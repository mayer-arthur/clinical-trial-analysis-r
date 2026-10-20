#===============================================================================
install.packages("survival")   #only if needed
library(survival)

#============================================================
#VETERANS ADMINISTRATION LUNG CANCER TRIAL
#Survival Analysis in R
#============================================================


#============================================================
#STEP 1 - LOAD PACKAGE AND DATA
#============================================================

#Install survival once if needed
#install.packages("survival")

#Load survival package
library(survival)

#Load clinical trial dataset
veteran <- survival::veteran

#Check dataset
head(veteran)
str(veteran)
summary(veteran)

#Check dimensions
dim(veteran)


#============================================================
#STEP 2 - UNDERSTAND THE VARIABLES
#============================================================

#Check treatment groups
table(veteran$trt)

#Check event status
table(veteran$status)

#Check cancer cell types
table(veteran$celltype)

#Check prior therapy
table(veteran$prior)

#Check missing values
colSums(is.na(veteran))


#============================================================
#STEP 3 - CLEAN AND LABEL VARIABLES
#============================================================

#Label treatment groups
veteran$treatment <- factor(
  veteran$trt,
  levels = c(1, 2),
  labels = c("Standard treatment", "Test treatment")
)

#Status is already correctly coded
#0 = censored/alive
#1 = death
veteran$event <- veteran$status

#Label cancer cell type
veteran$celltype <- factor(
  veteran$celltype,
  levels = c("squamous", "smallcell", "adeno", "large")
)

#Label prior therapy
veteran$prior_therapy <- factor(
  veteran$prior,
  levels = c(0, 10),
  labels = c("No", "Yes")
)

#Check cleaned variables
table(veteran$treatment)
table(veteran$event)
table(veteran$celltype)
table(veteran$prior_therapy)

#Confirm that deaths exist
cat("\nNumber of deaths:", sum(veteran$event == 1), "\n")
cat("Number censored:", sum(veteran$event == 0), "\n")


#============================================================
#STEP 4 - DESCRIPTIVE STATISTICS
#============================================================

#Sample size by treatment
table(veteran$treatment)

#Deaths by treatment
table(veteran$treatment, veteran$event)

#Mean age by treatment
aggregate(
  age ~ treatment,
  data = veteran,
  FUN = mean
)

#Median age by treatment
aggregate(
  age ~ treatment,
  data = veteran,
  FUN = median
)

#Mean Karnofsky score by treatment
aggregate(
  karno ~ treatment,
  data = veteran,
  FUN = mean
)

#Median survival time observed by treatment
aggregate(
  time ~ treatment,
  data = veteran,
  FUN = median
)


#============================================================
#STEP 5 - CREATE SURVIVAL OBJECT
#============================================================

#Create survival outcome
surv_object <- with(
  veteran,
  Surv(time = time, event = event)
)

#Inspect survival object
head(surv_object)


#============================================================
#STEP 6 - KAPLAN-MEIER ANALYSIS
#============================================================

#Fit Kaplan-Meier curves
km_fit <- survfit(
  Surv(time, event) ~ treatment,
  data = veteran
)

#Print Kaplan-Meier results
print(km_fit)

#Print detailed survival estimates
summary(km_fit)

#Print median survival by treatment
summary(km_fit)$table


#============================================================
#STEP 7 - PLOT KAPLAN-MEIER CURVES
#============================================================

#Create Kaplan-Meier plot
plot(
  km_fit,
  xlab = "Time (days)",
  ylab = "Survival probability",
  main = "Kaplan-Meier Survival Curves by Treatment Group",
  lty = c(1, 2),
  lwd = 2,
  mark.time = TRUE
)

#Add legend
legend(
  "topright",
  legend = levels(veteran$treatment),
  lty = c(1, 2),
  lwd = 2,
  bty = "n"
)


#============================================================
#STEP 8 - LOG-RANK TEST
#============================================================

#Compare survival curves
logrank_test <- survdiff(
  Surv(time, event) ~ treatment,
  data = veteran
)

#Print test
print(logrank_test)

#Calculate p-value
logrank_p <- pchisq(
  logrank_test$chisq,
  df = length(logrank_test$n) - 1,
  lower.tail = FALSE
)

#Print p-value
cat("\nLog-rank p-value:", round(logrank_p, 4), "\n")


#============================================================
#STEP 9 - UNADJUSTED COX MODEL
#============================================================

#Fit Cox proportional hazards model
cox_model <- coxph(
  Surv(time, event) ~ treatment,
  data = veteran
)

#Print full model
summary(cox_model)


#============================================================
#STEP 10 - EXTRACT HAZARD RATIO
#============================================================

#Extract Cox results
cox_summary <- summary(cox_model)

#Extract hazard ratio
hr <- cox_summary$conf.int[1, "exp(coef)"]

#Extract confidence interval
lower_ci <- cox_summary$conf.int[1, "lower .95"]
upper_ci <- cox_summary$conf.int[1, "upper .95"]

#Extract p-value
cox_p <- cox_summary$coefficients[1, "Pr(>|z|)"]

#Create clean results table
cox_results <- data.frame(
  Comparison = "Test vs Standard",
  Hazard_Ratio = round(hr, 3),
  Lower_95_CI = round(lower_ci, 3),
  Upper_95_CI = round(upper_ci, 3),
  P_value = round(cox_p, 4)
)

#Print results
print(cox_results)


#============================================================
#STEP 11 - CHECK PROPORTIONAL HAZARDS ASSUMPTION
#============================================================

#Test proportional hazards assumption
ph_test <- cox.zph(cox_model)

#Print test
print(ph_test)

#Plot diagnostic
plot(ph_test)


#============================================================
#STEP 12 - ADJUSTED COX MODEL
#============================================================

#Fit adjusted Cox model
adjusted_cox <- coxph(
  Surv(time, event) ~
    treatment +
    age +
    karno +
    celltype +
    diagtime +
    prior_therapy,
  data = veteran
)

#Print adjusted model
summary(adjusted_cox)


#============================================================
#STEP 13 - CHECK ADJUSTED MODEL ASSUMPTION
#============================================================

#Test proportional hazards assumption
adjusted_ph_test <- cox.zph(adjusted_cox)

#Print test
print(adjusted_ph_test)


#============================================================
#STEP 14 - FINAL KEY RESULTS
#============================================================

#Print project summary
cat("\n========================================\n")
cat("CLINICAL TRIAL SURVIVAL ANALYSIS\n")
cat("========================================\n")

cat("\nPatients:", nrow(veteran))
cat("\nDeaths:", sum(veteran$event == 1))
cat("\nCensored:", sum(veteran$event == 0))

cat("\n\nLog-rank p-value:", round(logrank_p, 4))

cat("\n\nUnadjusted Cox model:")
cat("\nHazard ratio:", round(hr, 3))
cat(
  "\n95% CI:",
  paste0(
    "(",
    round(lower_ci, 3),
    ", ",
    round(upper_ci, 3),
    ")"
  )
)
cat("\nP-value:", round(cox_p, 4))

cat("\n\nAnalysis complete.\n")