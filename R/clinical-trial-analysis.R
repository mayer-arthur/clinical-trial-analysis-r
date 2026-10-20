#===============================================================================
install.packages("survival")   #only if needed
library(survival)

#Veteran Clinical Trial Survival Analysis
#Initial data exploration

#Load dataset
data(veteran)

#Inspect the data
head(veteran)
str(veteran)
summary(veteran)

#Number of observations and variables
dim(veteran)

#Check missing values
colSums(is.na(veteran))

#Look at treatment groups
table(veteran$trt)

#Look at cancer cell types
table(veteran$celltype)

#Check the official documentation
?veteran
#===============================================================================
# -----------------------------
# 1. Prepare the data
# -----------------------------

#Treatment group
veteran$treatment <- factor(
  veteran$trt,
  levels = c(1, 2),
  labels = c("Standard treatment", "Test treatment")
)

#Event indicator
#In this dataset:
#status = 1 -> censored
#status = 2 -> death

veteran$event <- ifelse(veteran$status == 2, 1, 0)

#Cancer cell type
veteran$celltype <- factor(veteran$celltype)

#Prior therapy
veteran$prior_therapy <- factor(
  veteran$prior,
  levels = c(0, 10),
  labels = c("No", "Yes")
)

#Check the cleaned variables
table(veteran$treatment)
table(veteran$event)
table(veteran$celltype)
table(veteran$prior_therapy)

# -----------------------------
# 2. Create survival object
# -----------------------------

surv_object <- with(
  veteran,
  Surv(time = time, event = event)
)

head(surv_object)

# -----------------------------
# 3. Kaplan-Meier analysis
# -----------------------------
km_fit <- survfit(
  Surv(time, event) ~ treatment,
  data = veteran
)

km_fit
summary(km_fit)

plot(
  km_fit,
  xlab = "Time (days)",
  ylab = "Survival probability",
  main = "Kaplan-Meier Survival Curves by Treatment Group",
  lty = c(1, 2),
  lwd = 2
)

legend(
  "topright",
  legend = levels(veteran$treatment),
  lty = c(1, 2),
  lwd = 2
)
#===============================================================================