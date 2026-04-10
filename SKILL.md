# SKILL.md — R Techniques Reference for Data Analysis

> **Purpose**: Quick-reference guide summarizing every technique covered in  
> `R-Script 1.R`, `R_script2.R`, `R_Script3.R`, and `R_Script4.R`.  
> Each section includes the **concept**, the **generic syntax**, and a  
> **ready-to-use snippet** targeting the `StudentPerformanceFactors.csv` dataset.

---

## Table of Contents

1. [Environment & Working Directory](#1-environment--working-directory)
2. [Vectors, Factors & Data Types](#2-vectors-factors--data-types)
3. [Basic Descriptive Statistics](#3-basic-descriptive-statistics)
4. [Random Sampling](#4-random-sampling)
5. [Reading & Loading Data](#5-reading--loading-data)
6. [Data Exploration](#6-data-exploration)
7. [Data Filtering with dplyr (Pipe Operator)](#7-data-filtering-with-dplyr-pipe-operator)
8. [Saving & Exporting Data](#8-saving--exporting-data)
9. [Summary Tables with gtsummary](#9-summary-tables-with-gtsummary)
10. [Exporting Tables to Word](#10-exporting-tables-to-word)
11. [Subsetting Rows & Columns](#11-subsetting-rows--columns)
12. [Loops & Repeated Sampling](#12-loops--repeated-sampling)
13. [Confidence Intervals (Manual Calculation)](#13-confidence-intervals-manual-calculation)
14. [Confidence Interval Plot](#14-confidence-interval-plot)
15. [Z-Test (One-Sample)](#15-z-test-one-sample)
16. [T-Test (One-Sample)](#16-t-test-one-sample)
17. [Extracting Test Results](#17-extracting-test-results)
18. [Dataset Overview](#18-dataset-overview)

---

## 1. Environment & Working Directory

**Source**: R-Script 1 (line 3)

```r
# Check current working directory
getwd()

# Set working directory (if needed)
setwd("d:/eui/Second Year/second term/stat project")
```

---

## 2. Vectors, Factors & Data Types

**Source**: R-Script 1 (lines 7–40)

### Creating Vectors

```r
# Numeric vector
x <- c(5, 6, 7)

# Character vector
Body_Style <- c("Sedan", "SUV", "Truck", "Other")

# Note: R is case-sensitive — Body_Style ≠ body_style
```

### Creating Factors

```r
x <- factor(c("A", "B", "A", "C"))

str(x)       # Structure — shows factor levels internally
levels(x)    # Unique levels: "A" "B" "C"
class(x)     # "factor"
```

### 📌 For StudentPerformanceFactors.csv

```r
df <- read.csv("StudentPerformanceFactors.csv")

# Convert categorical columns to factors
df$Parental_Involvement <- factor(df$Parental_Involvement)
df$Motivation_Level     <- factor(df$Motivation_Level)
df$School_Type          <- factor(df$School_Type)
df$Gender               <- factor(df$Gender)

levels(df$Parental_Involvement)   # "High" "Low" "Medium"
levels(df$Motivation_Level)       # "High" "Low" "Medium"
```

---

## 3. Basic Descriptive Statistics

**Source**: R-Script 1 (lines 17–24), R-Script 3 (lines 50–51)

```r
sum(x)        # Sum of vector
mean(x)       # Arithmetic mean
sd(x)         # Standard deviation
x_bar <- mean(x)   # Store mean in a variable
```

### 📌 For StudentPerformanceFactors.csv

```r
df <- read.csv("StudentPerformanceFactors.csv")

mean(df$Exam_Score)           # Mean exam score
sd(df$Exam_Score)             # SD of exam score
mean(df$Hours_Studied)        # Mean hours studied
sd(df$Hours_Studied)          # SD of hours studied
mean(df$Attendance)           # Mean attendance
summary(df)                   # Full summary of all variables
```

---

## 4. Random Sampling

**Source**: R-Script 1 (lines 44–46, 89), R-Script 3 (lines 36–46)

```r
# Simple random sample from a range
My_sample <- sample(0:1000, 5)

# Random sample from a population vector
samp <- sample(population, 60)

# Random sample of ROWS from a data frame (preserves all columns)
sampledata <- df[sample(nrow(df), 100), ]

# Set seed for reproducibility
set.seed(1)
```

### 📌 For StudentPerformanceFactors.csv

```r
df <- read.csv("StudentPerformanceFactors.csv")

set.seed(42)
sample_df <- df[sample(nrow(df), 200), ]   # Random 200 students

# Sample a single column
sample_scores <- sample(df$Exam_Score, 100)
```

---

## 5. Reading & Loading Data

**Source**: R-Script 1 (lines 50, 70–72), R-Script 2 (lines 4–6, 33–34)

### From clipboard (tab-separated)

```r
Maternity <- read.table(file = "clipboard", sep = "\t", header = TRUE)
```

### Downloading & loading .RData files

```r
download.file("http://www.openintro.org/stat/data/ames.RData", destfile = "ames.RData")
load("ames.RData")
```

### Reading CSV files

```r
df <- read.csv("StudentPerformanceFactors.csv")
```

### Saving & loading .rda files

```r
save(My_Data, file = "My_Data.rda")
load("My_Data.rda")
```

---

## 6. Data Exploration

**Source**: R-Script 1 (lines 74–84), R-Script 3 (lines 40–44), R-Script 4 (lines 12–16)

```r
str(df)       # Structure — variable types and first values
head(df)      # First 6 rows
dim(df)       # Dimensions: (rows, columns)
nrow(df)      # Number of rows
ncol(df)      # Number of columns
names(df)     # Column names
summary(df)   # Min, Q1, Median, Mean, Q3, Max for numerics; counts for factors
View(df)      # Open data viewer (RStudio)
```

### Frequency Tables

```r
table(df$Parental_Involvement)   # Frequency table for a factor
levels(df$School_Type)           # List unique levels of a factor
```

### 📌 For StudentPerformanceFactors.csv

```r
df <- read.csv("StudentPerformanceFactors.csv")

str(df)                          # 6,607 obs. of 20 variables
dim(df)                          # 6607 × 20
names(df)                        # All 20 variable names
summary(df)                      # Descriptive summary
table(df$Gender)                 # Male / Female counts
table(df$School_Type)            # Public / Private counts
table(df$Peer_Influence)         # Positive / Neutral / Negative
```

---

## 7. Data Filtering with dplyr (Pipe Operator)

**Source**: R-Script 2 (lines 18–31)

```r
install.packages("dplyr")
library(dplyr)

# Glimpse (tidyverse alternative to str)
glimpse(df)

# Filter rows using pipe operator %>%
filtered <- df %>% filter(Neighborhood == "Blmngtn" | Sale.Condition == "Normal")
```

### 📌 For StudentPerformanceFactors.csv

```r
library(dplyr)

# Students with High parental involvement
high_involvement <- df %>% filter(Parental_Involvement == "High")

# Students in Public school with High motivation
public_motivated <- df %>% filter(School_Type == "Public" & Motivation_Level == "High")

# Students who study > 20 hours AND have Exam_Score > 70
top_students <- df %>% filter(Hours_Studied > 20 & Exam_Score > 70)

# Students with learning disabilities
ld_students <- df %>% filter(Learning_Disabilities == "Yes")

# Combine conditions with OR
subset1 <- df %>% filter(Gender == "Female" | Parental_Involvement == "High")
```

---

## 8. Saving & Exporting Data

**Source**: R-Script 2 (lines 33–34)

```r
# Save as R binary
save(My_Data, file = "My_Data.rda")
load("My_Data.rda")

# Save as CSV
write.csv(df, file = "output.csv", row.names = FALSE)
```

---

## 9. Summary Tables with gtsummary

**Source**: R-Script 2 (lines 37–58)

### Categorical-only table

```r
install.packages("gtsummary")
library(gtsummary)

tbl <- df %>%
  select(Var1, Var2, Var3) %>%
  tbl_summary(missing = "always", digits = all_categorical() ~ 2)
tbl
```

### Mixed (categorical + continuous) table

```r
tbl <- df %>%
  select(Cat_Var1, Cat_Var2, Num_Var1) %>%
  tbl_summary(
    statistic = list(
      all_continuous()  ~ "{mean} ± {sd}",
      all_categorical() ~ "{n} ({p}%)"
    )
  )
tbl
```

### 📌 For StudentPerformanceFactors.csv

```r
library(gtsummary)

# Categorical summary
tbl_cat <- df %>%
  select(Gender, School_Type, Parental_Involvement, Motivation_Level, Peer_Influence) %>%
  tbl_summary(missing = "always", digits = all_categorical() ~ 2)

# Mixed summary with Exam_Score
tbl_mixed <- df %>%
  select(Gender, School_Type, Exam_Score, Hours_Studied, Attendance) %>%
  tbl_summary(
    statistic = list(
      all_continuous()  ~ "{mean} ± {sd}",
      all_categorical() ~ "{n} ({p}%)"
    )
  )
```

---

## 10. Exporting Tables to Word

**Source**: R-Script 2 (lines 44–47)

```r
install.packages("flextable")
library(flextable)

# Convert gtsummary table to flextable, then export
ft <- as_flex_table(tbl, include = everything())
save_as_docx(ft, path = "SummaryTable.docx")
```

### 📌 For StudentPerformanceFactors.csv

```r
ft <- as_flex_table(tbl_mixed, include = everything())
save_as_docx(ft, path = "StudentPerformance_Summary.docx")
```

---

## 11. Subsetting Rows & Columns

**Source**: R-Script 3 (lines 22–34), R-Script 4 (lines 6–10)

```r
# General syntax: dataset[rows, columns]

df[1:5, ]        # First 5 rows, all columns
df[, 1:5]        # All rows, first 5 columns
df[1:5, 1:5]     # First 5 rows × first 5 columns
df[, ]           # Entire dataset (copy)
```

### 📌 For StudentPerformanceFactors.csv

```r
df <- read.csv("StudentPerformanceFactors.csv")

# First 10 students, all variables
df[1:10, ]

# All students, first 5 variables only
df[, 1:5]

# Select specific columns by name
df[, c("Hours_Studied", "Attendance", "Exam_Score")]

# Rows where Exam_Score > 80
df[df$Exam_Score > 80, ]
```

---

## 12. Loops & Repeated Sampling

**Source**: R-Script 2 (lines 61–78)

### Concept: simulate sampling distribution by drawing multiple samples

```r
# Initialize empty vectors
samp_mean <- rep(NA, 50)     # 50 slots filled with NA
samp_sd   <- rep(0, 50)      # 50 slots filled with 0

# Draw 50 samples, each of size n = 60
n <- 60
for (i in 1:50) {
  samp          <- sample(population, n)
  samp_mean[i]  <- mean(samp)
  samp_sd[i]    <- sd(samp)
}
```

### 📌 For StudentPerformanceFactors.csv

```r
df <- read.csv("StudentPerformanceFactors.csv")
population <- df$Exam_Score

samp_mean <- rep(NA, 50)
samp_sd   <- rep(NA, 50)

n <- 100
set.seed(42)
for (i in 1:50) {
  samp          <- sample(population, n)
  samp_mean[i]  <- mean(samp)
  samp_sd[i]    <- sd(samp)
}

# View results
samp_mean
samp_sd
hist(samp_mean, main = "Sampling Distribution of Exam Score Means", xlab = "Sample Mean")
```

---

## 13. Confidence Intervals (Manual Calculation)

**Source**: R-Script 1 (lines 58–65, 93–97), R-Script 2 (lines 11–16, 80–83)

### Using t-distribution (unknown σ)

```r
x_bar    <- mean(x)
s        <- sd(x)
n        <- length(x)
LowerLim <- x_bar + qt(0.025, n - 1) * s / sqrt(n)
UpperLim <- x_bar + qt(0.975, n - 1) * s / sqrt(n)

# Or in one line:
mean(x) + qt(c(0.025, 0.975), n - 1) * sd(x) / sqrt(n)
```

### Using z-distribution (known σ or large sample)

```r
lower <- sample_mean - 1.96 * se
upper <- sample_mean + 1.96 * se
c(lower, upper)

# Standard error
se <- sd(samp) / sqrt(n)
```

### Vectorized CI for many samples

```r
lower_vector <- samp_mean - 1.96 * samp_sd / sqrt(n)
upper_vector <- samp_mean + 1.96 * samp_sd / sqrt(n)
```

### 📌 For StudentPerformanceFactors.csv

```r
df <- read.csv("StudentPerformanceFactors.csv")

# 95% CI for mean Exam_Score (using t-distribution)
x <- df$Exam_Score
x_bar <- mean(x)
s     <- sd(x)
n     <- length(x)
CI <- x_bar + qt(c(0.025, 0.975), n - 1) * s / sqrt(n)
cat("95% CI for Exam Score:", CI[1], "to", CI[2], "\n")

# 95% CI for mean Hours_Studied
y <- df$Hours_Studied
CI_hours <- mean(y) + qt(c(0.025, 0.975), length(y) - 1) * sd(y) / sqrt(length(y))
cat("95% CI for Hours Studied:", CI_hours[1], "to", CI_hours[2], "\n")
```

---

## 14. Confidence Interval Plot

**Source**: R-Script 2 (line 84)

```r
# Requires openintro package
library(openintro)

plot_ci(lower_vector, upper_vector, mean(population))
```

### 📌 For StudentPerformanceFactors.csv

```r
library(openintro)

population <- df$Exam_Score
# After running the loop from Section 12:
lower_vector <- samp_mean - 1.96 * samp_sd / sqrt(n)
upper_vector <- samp_mean + 1.96 * samp_sd / sqrt(n)

plot_ci(lower_vector, upper_vector, mean(population))
# Red intervals do NOT contain the true population mean
```

---

## 15. Z-Test (One-Sample)

**Source**: R-Script 3 (lines 2–15, 53–58), R-Script 4 (lines 25–30)

### Requirements

- Known population standard deviation (σ)
- Uses the `BSDA` package

```r
install.packages("BSDA")
library(BSDA)

# Basic z-test (two-sided, H₀: μ = mu_0)
z_test <- z.test(sample_data,
                 mu = 10,              # Hypothesized mean
                 sigma.x = 10,         # Known population SD
                 conf.level = 0.95)
z_test

# One-sided alternatives
z_test <- z.test(sample_data, mu = 100000, sigma.x = 79886.69,
                 conf.level = 0.95, alternative = "two.sided")
# alternative = "less"    →  H₁: μ < μ₀
# alternative = "greater" →  H₁: μ > μ₀
```

### Viewing z-test output

```r
ls(z_test)           # List all output components
z_test$statistic     # Z-statistic
z_test$p.value       # p-value
z_test$conf.int      # Confidence interval
z_test$estimate      # Sample mean
```

### 📌 For StudentPerformanceFactors.csv

```r
library(BSDA)

df <- read.csv("StudentPerformanceFactors.csv")

# Suppose we know population SD of Exam_Score (e.g., from prior research)
pop_sd <- sd(df$Exam_Score)   # Using full data as proxy

# Take a sample and test H₀: μ = 67
set.seed(42)
sample_scores <- sample(df$Exam_Score, 100)

z_result <- z.test(sample_scores,
                   mu = 67,
                   sigma.x = pop_sd,
                   conf.level = 0.95,
                   alternative = "two.sided")
z_result
z_result$p.value
z_result$conf.int
```

---

## 16. T-Test (One-Sample)

**Source**: R-Script 3 (lines 64–78), R-Script 4 (lines 38–50)

### When to use

- Population σ is **unknown** (most real-world cases)
- Uses sample standard deviation as estimate

```r
# Default: H₀: μ = 0, two-sided
t.test(sampledata)

# Specify hypothesized mean
t.test(sampledata, mu = 50)

# One-sided
t.test(sampledata, mu = 50, alternative = "greater")
```

### 📌 For StudentPerformanceFactors.csv

```r
df <- read.csv("StudentPerformanceFactors.csv")

# Test if mean Exam_Score differs from 67
t_result <- t.test(df$Exam_Score, mu = 67)
t_result

# Test if mean Hours_Studied differs from 20
t_result2 <- t.test(df$Hours_Studied, mu = 20)
t_result2

# One-sided: is mean Exam_Score greater than 65?
t.test(df$Exam_Score, mu = 65, alternative = "greater")
```

---

## 17. Extracting Test Results

**Source**: R-Script 3 (lines 68–78), R-Script 4 (lines 40–50)

```r
result <- t.test(sampledata)

typeof(result)            # "list"
ls(result)                # All available components

result$statistic          # t-statistic
result$p.value            # p-value
result$conf.int           # Confidence interval
result$estimate           # Sample mean
result$parameter          # Degrees of freedom
result$method             # "One Sample t-test"
result$null.value         # Hypothesized mean (mu)
result$stderr             # Standard error
result$alternative        # "two.sided", "less", or "greater"
```

### 📌 For StudentPerformanceFactors.csv

```r
result <- t.test(df$Exam_Score, mu = 67)

cat("t-statistic:", result$statistic, "\n")
cat("p-value:", result$p.value, "\n")
cat("95% CI:", result$conf.int[1], "to", result$conf.int[2], "\n")
cat("Sample mean:", result$estimate, "\n")

# Decision rule
if (result$p.value < 0.05) {
  cat("Reject H0: Mean Exam Score is significantly different from 67\n")
} else {
  cat("Fail to reject H0: No significant difference from 67\n")
}
```

---

## 18. Dataset Overview

### StudentPerformanceFactors.csv — Variable Dictionary

| # | Variable | Type | Description |
|---|----------|------|-------------|
| 1 | `Hours_Studied` | Numeric | Hours spent studying |
| 2 | `Attendance` | Numeric | Attendance percentage |
| 3 | `Parental_Involvement` | Categorical | Low / Medium / High |
| 4 | `Access_to_Resources` | Categorical | Low / Medium / High |
| 5 | `Extracurricular_Activities` | Categorical | Yes / No |
| 6 | `Sleep_Hours` | Numeric | Hours of sleep |
| 7 | `Previous_Scores` | Numeric | Previous exam scores |
| 8 | `Motivation_Level` | Categorical | Low / Medium / High |
| 9 | `Internet_Access` | Categorical | Yes / No |
| 10 | `Tutoring_Sessions` | Numeric | Number of tutoring sessions |
| 11 | `Family_Income` | Categorical | Low / Medium / High |
| 12 | `Teacher_Quality` | Categorical | Low / Medium / High |
| 13 | `School_Type` | Categorical | Public / Private |
| 14 | `Peer_Influence` | Categorical | Positive / Neutral / Negative |
| 15 | `Physical_Activity` | Numeric | Hours of physical activity |
| 16 | `Learning_Disabilities` | Categorical | Yes / No |
| 17 | `Parental_Education_Level` | Categorical | High School / College / Postgraduate |
| 18 | `Distance_from_Home` | Categorical | Near / Moderate / Far |
| 19 | `Gender` | Categorical | Male / Female |
| 20 | `Exam_Score` | Numeric | **Target variable** — Final exam score |

> **Observations**: 6,607 rows (some missing values exist in several columns)

---

## Quick-Start Template

Copy this to begin your analysis immediately:

```r
# ============================================
# Student Performance Factors — Quick Start
# ============================================

# 1. Load packages
library(dplyr)
library(gtsummary)
library(flextable)
library(BSDA)

# 2. Read data
df <- read.csv("StudentPerformanceFactors.csv")

# 3. Explore
str(df)
dim(df)
summary(df)

# 4. Convert categoricals to factors
cat_cols <- c("Parental_Involvement", "Access_to_Resources",
              "Extracurricular_Activities", "Motivation_Level",
              "Internet_Access", "Family_Income", "Teacher_Quality",
              "School_Type", "Peer_Influence", "Learning_Disabilities",
              "Parental_Education_Level", "Distance_from_Home", "Gender")
df[cat_cols] <- lapply(df[cat_cols], factor)

# 5. Descriptive statistics
mean(df$Exam_Score)
sd(df$Exam_Score)
table(df$Gender)

# 6. Summary table
tbl <- df %>%
  select(Gender, School_Type, Exam_Score, Hours_Studied) %>%
  tbl_summary(
    statistic = list(
      all_continuous()  ~ "{mean} ± {sd}",
      all_categorical() ~ "{n} ({p}%)"
    )
  )
tbl

# 7. Confidence interval for Exam_Score
x <- df$Exam_Score
CI <- mean(x) + qt(c(0.025, 0.975), length(x) - 1) * sd(x) / sqrt(length(x))
cat("95% CI:", CI, "\n")

# 8. One-sample t-test
t.test(df$Exam_Score, mu = 67)

# 9. Export table to Word
ft <- as_flex_table(tbl)
save_as_docx(ft, path = "StudentPerformance_Summary.docx")
```

---

## Required Packages Summary

| Package | Purpose | Install |
|---------|---------|---------|
| `dplyr` | Data manipulation, filtering, piping | `install.packages("dplyr")` |
| `gtsummary` | Publication-ready summary tables | `install.packages("gtsummary")` |
| `flextable` | Convert tables to Word-compatible format | `install.packages("flextable")` |
| `BSDA` | Z-test for one-sample hypothesis testing | `install.packages("BSDA")` |
| `openintro` | CI plots, example datasets | `install.packages("openintro")` |

---

*Generated on 2026-04-10 for the EUI Second Year Statistics Project.*
