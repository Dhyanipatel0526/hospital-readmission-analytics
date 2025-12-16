# Hospital Readmission Analytics – Main Script
# Author: Dhyani Snehal Patel

# Load helper
source("R/utils.R")

required_pkgs <- c("tidyverse", "caret", "randomForest", "pROC")
load_or_install(required_pkgs)

# 1. Load data --------------------------------------------------------------

data_path <- "data/hospital_readmissions_sample.csv"
df <- readr::read_csv(data_path, show_col_types = FALSE)

cat("Loaded dataset with", nrow(df), "rows and", ncol(df), "columns.\n\n")

# 2. Basic preprocessing ----------------------------------------------------

df <- df %>%
  mutate(
    gender = factor(gender),
    diagnosis_group = factor(diagnosis_group),
    discharge_disposition = factor(discharge_disposition),
    emergency_admission = factor(emergency_admission),
    readmitted_30d = factor(readmitted_30d, levels = c(0, 1), labels = c("No", "Yes"))
  )

# Quick summary
print(dplyr::count(df, readmitted_30d))
cat("\nSummary of numeric variables:\n")
print(summary(df %>% dplyr::select(age, length_of_stay, num_prev_admissions,
                                   chronic_conditions, lab_risk_score)))

# 3. Train / test split -----------------------------------------------------

set.seed(42)
train_idx <- caret::createDataPartition(df$readmitted_30d, p = 0.7, list = FALSE)
train_df <- df[train_idx, ]
test_df  <- df[-train_idx, ]

cat("\nTrain size:", nrow(train_df), " Test size:", nrow(test_df), "\n")

# 4. Modeling: Logistic Regression -----------------------------------------

logit_formula <- readmitted_30d ~ age + gender + length_of_stay +
  num_prev_admissions + chronic_conditions + emergency_admission +
  diagnosis_group + lab_risk_score + discharge_disposition

logit_model <- glm(logit_formula, data = train_df, family = binomial)

cat("\n=== Logistic Regression Summary (truncated) ===\n")
print(summary(logit_model)$coefficients[1:8, ])

# Predictions
logit_probs <- predict(logit_model, newdata = test_df, type = "response")
logit_pred  <- ifelse(logit_probs > 0.5, "Yes", "No") %>% factor(levels = c("No", "Yes"))

cat("\n=== Logistic Regression Performance ===\n")
print(caret::confusionMatrix(logit_pred, test_df$readmitted_30d))

# 5. Modeling: Random Forest via caret -------------------------------------

ctrl <- caret::trainControl(
  method = "repeatedcv",
  number = 5,
  repeats = 1,
  classProbs = TRUE,
  summaryFunction = caret::twoClassSummary
)

set.seed(42)
rf_model <- caret::train(
  logit_formula,
  data = train_df,
  method = "rf",
  metric = "ROC",
  trControl = ctrl
)

cat("\n=== Random Forest Model (caret) ===\n")
print(rf_model)

rf_probs <- predict(rf_model, newdata = test_df, type = "prob")[, "Yes"]
rf_pred  <- predict(rf_model, newdata = test_df)

cat("\n=== Random Forest Performance ===\n")
print(caret::confusionMatrix(rf_pred, test_df$readmitted_30d))

# 6. ROC Curve for Random Forest -------------------------------------------

if (!dir.exists("plots")) dir.create("plots")

roc_obj <- pROC::roc(response = test_df$readmitted_30d,
                     predictor = rf_probs,
                     levels = c("No", "Yes"))

auc_val <- pROC::auc(roc_obj)
cat("\nRandom Forest AUC:", as.numeric(auc_val), "\n")

png(filename = "plots/roc_random_forest.png", width = 720, height = 480)
plot(roc_obj, col = "blue", lwd = 2, main = sprintf("ROC Curve - Random Forest (AUC = %.3f)", auc_val))
abline(a = 0, b = 1, lty = 2, col = "gray")
dev.off()

cat("\nROC curve saved to plots/roc_random_forest.png\n")
cat("\nDone. You can now open notebooks/hospital_readmission_analysis.Rmd for a full report.\n")
