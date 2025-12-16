# Hospital Readmission Analytics in R – Dhyani Snehal Patel

This repository contains an end-to-end **data analytics and predictive modeling project in R**
for **30-day hospital readmission prediction**.

It is designed as a professional portfolio project for:

- **CS 696 – Special Topics in Computer Science (Applications in Analytics Using R)**
- And to support data analytics / data science job applications.

---

## ✨ Project Highlights

- Synthetic but realistic **hospital readmission dataset** included in `data/hospital_readmissions_sample.csv`
- Implemented in **R** with:
  - Exploratory Data Analysis (EDA)
  - Data cleaning & feature engineering
  - Predictive modeling:
    - Logistic Regression
    - Random Forest (via `caret`)
  - Model evaluation:
    - Confusion matrix, accuracy, sensitivity, specificity
    - ROC curve & AUC (`pROC`)

---

## 🧱 Project Structure

```text
hospital-readmission-analytics-r/
├── R/
│   ├── main.R                    # main analysis & modeling script
│   └── utils.R                   # helper functions (e.g., package loader)
├── data/
│   └── hospital_readmissions_sample.csv
├── notebooks/
│   └── hospital_readmission_analysis.Rmd   # R Markdown template for report
├── .gitignore
└── README.md
```

---

## ▶ How to Run (R)

1. Open **RStudio** (recommended) or R terminal.

2. Set the working directory to the project root, for example:

```r
setwd("path/to/hospital-readmission-analytics-r")
```

3. Run the main script:

```r
source("R/main.R")
```

This will:

- Load the dataset
- Do basic preprocessing
- Split into train/test
- Train Logistic Regression and Random Forest models
- Print evaluation metrics
- Generate an ROC curve plot (`plots/roc_random_forest.png`)

---

## 📓 R Markdown Report

Open `notebooks/hospital_readmission_analysis.Rmd` in RStudio:

- Knit it to **HTML** or **PDF** to generate a full report
- You can modify text, EDA, visualizations, and descriptions easily for your CS 696 assignment

---

## 📊 Dataset Description

`data/hospital_readmissions_sample.csv` (synthetic, ~250 rows) contains:

- `patient_id` – unique patient identifier
- `age` – age in years
- `gender` – Male / Female
- `length_of_stay` – days in hospital
- `num_prev_admissions` – previous admissions count
- `chronic_conditions` – number of chronic conditions
- `emergency_admission` – 1 if emergency, 0 otherwise
- `diagnosis_group` – broad category (e.g., Cardio, Respiratory, Metabolic, Other)
- `lab_risk_score` – aggregated lab-risk index
- `discharge_disposition` – Home / Rehab / Other
- `readmitted_30d` – **target (0 = No, 1 = Yes)**

---

## 👤 Author

**Name:** Dhyani Snehal Patel  
**Course:** CS 696 – Special Topics in Computer Science (Applications in Analytics Using R)  
**Focus:** Healthcare Analytics, Predictive Modeling in R
