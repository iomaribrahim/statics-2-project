# Student Performance Factors — Final Statistics Project Report
## EUI | Second Year | Second Term | 2025–2026

---

## Introduction to the Dataset

### Dataset Background

The dataset **StudentPerformanceFactors.csv** contains information collected on students and various factors potentially influencing their academic performance. The full dataset includes **6,607 observations** across **20 variables** covering demographics, study habits, school environment, and social factors.

**Dataset structure (from R console):**

```
'data.frame': 6607 obs. of 20 variables:
 $ Hours_Studied              : int  23 19 24 29 19 ...
 $ Attendance                 : int  84 64 98 89 92 ...
 $ Parental_Involvement       : chr  "Low" "Low" "Medium" ...
 $ Access_to_Resources        : chr  "High" "Medium" "Medium" ...
 $ Extracurricular_Activities : chr  "No" "No" "Yes" ...
 $ Sleep_Hours                : int  7 8 7 8 6 ...
 $ Previous_Scores            : int  73 59 91 98 65 ...
 $ Motivation_Level           : chr  "Low" "Low" "Medium" ...
 $ Internet_Access            : chr  "Yes" "Yes" "Yes" ...
 $ Tutoring_Sessions          : int  0 2 2 1 3 ...
 $ Family_Income              : chr  "Low" "Medium" "Medium" ...
 $ Teacher_Quality            : chr  "Medium" "Medium" "Medium" ...
 $ School_Type                : chr  "Public" "Public" "Public" ...
 $ Peer_Influence             : chr  "Positive" "Negative" "Neutral" ...
 $ Physical_Activity          : int  3 4 4 4 4 ...
 $ Learning_Disabilities      : chr  "No" "No" "No" ...
 $ Parental_Education_Level   : chr  "High School" "College" ...
 $ Distance_from_Home         : chr  "Near" "Moderate" "Near" ...
 $ Gender                     : chr  "Male" "Female" "Male" ...
 $ Exam_Score                 : int  67 61 74 71 70 ...
```

### Variables Selected for This Project

For this analysis, we focus on **6 variables** — 3 categorical and 3 quantitative:

| # | Variable | Type | Values / Range |
|---|----------|------|----------------|
| 1 | `Gender` | Categorical | Female, Male |
| 2 | `Distance_from_Home` | Categorical | Far, Moderate, Near |
| 3 | `Peer_Influence` | Categorical | Negative, Neutral, Positive |
| 4 | `Hours_Studied` | Quantitative (Discrete) | 1 – 44 hours/day |
| 5 | `Sleep_Hours` | Quantitative (Discrete) | 4 – 10 hours/night |
| 6 | `Previous_Scores` | Quantitative (Continuous) | 50 – 100 |

**Factor levels confirmed by R:**
```
Gender levels           : Female Male
Distance_from_Home levels: Far Moderate Near
Peer_Influence levels   : Negative Neutral Positive

Total number of observations: 6607
Complete cases (no NA)     : 6607
```

> The dataset is complete — **no missing values** in the 6 selected variables.

---

## Section 1 — Descriptive Statistics

### 1a. Quantitative Variables — Summary Statistics

**Console output:**
```
--- Hours Studied ---
Mean  : 19.97533
SD    : 5.990594
Min   : 1
Max   : 44
Median: 20

--- Sleep Hours ---
Mean  : 7.02906
SD    : 1.46812
Min   : 4
Max   : 10
Median: 7

--- Previous Scores ---
Mean  : 75.07053
SD    : 14.39978
Min   : 50
Max   : 100
Median: 75
```

**Summary table:**

| Statistic | Hours Studied | Sleep Hours | Previous Scores |
|-----------|:-------------:|:-----------:|:---------------:|
| **Mean** | 19.98 hrs | 7.03 hrs | 75.07 |
| **SD** | 5.99 | 1.47 | 14.40 |
| **Median** | 20 | 7 | 75 |
| **Min** | 1 | 4 | 50 |
| **Max** | 44 | 10 | 100 |

**Interpretation:**
- **Hours Studied**: Students study an average of ~20 hours, with high variability (SD ≈ 6). The range from 1 to 44 hours indicates highly diverse study habits.
- **Sleep Hours**: The average (~7 hrs) closely matches the recommended 7–8 hours, with low variation (SD ≈ 1.47).
- **Previous Scores**: Well-centred distribution averaging ~75/100 (SD ≈ 14.4), roughly symmetric around the median.

![Section 2 — Histograms of Quantitative Variables](C:\Users\iomar\.gemini\antigravity\brain\9646e3e2-3869-42ba-9fea-7c1cc969cc34\Section2_Plot1_Descriptive_Histograms_Quantitative.png)

![Section 2 — Boxplots of Quantitative Variables](C:\Users\iomar\.gemini\antigravity\brain\9646e3e2-3869-42ba-9fea-7c1cc969cc34\Section2_Plot3_Descriptive_Boxplots.png)

---

### 1b. Categorical Variables — Frequency Distributions

**Console output:**
```
--- Gender ---
Female   Male
  2793   3814
Proportions:
Female   Male
 42.27  57.73

--- Distance from Home ---
     Far  Moderate      Near
      67       658      1998      3884
Proportions:
      Far  Moderate      Near
     1.01      9.96     30.24     58.79

--- Peer Influence ---
Negative  Neutral  Positive
    1377     2592      2638
Proportions:
Negative  Neutral  Positive
   20.84    39.23     39.93
```

> [!NOTE]
> The Distance_from_Home variable has an unexpected empty-string level (count 67) which is treated as a separate category by R. This reflects a minor data quality issue.

**Summary tables:**

**Gender:**
| Category | Count | % |
|----------|------:|--:|
| Female | 2,793 | 42.27% |
| Male | 3,814 | 57.73% |

**Distance from Home:**
| Category | Count | % |
|----------|------:|--:|
| Far | 658 | 9.96% |
| Moderate | 1,998 | 30.24% |
| Near | 3,884 | 58.79% |

**Peer Influence:**
| Category | Count | % |
|----------|------:|--:|
| Negative | 1,377 | 20.84% |
| Neutral | 2,592 | 39.23% |
| Positive | 2,638 | 39.93% |

**Interpretation:**
- Males (57.7%) outnumber females (42.3%) in the dataset.
- The majority of students (58.8%) live **near** school; only ~10% live far.
- Peer influence is split fairly evenly between Neutral (39.2%) and Positive (39.9%), with Negative being the minority (20.8%).

![Section 2 — Bar Charts of Categorical Variables](C:\Users\iomar\.gemini\antigravity\brain\9646e3e2-3869-42ba-9fea-7c1cc969cc34\Section2_Plot2_Descriptive_BarCharts_Categorical.png)

---

## Section 2 — Sampling

We draw a **Simple Random Sample without replacement** of **n = 200** students from the population of 6,607, using `set.seed(123)` for full reproducibility.

**Why n = 200?**
A sample of 200 satisfies the Central Limit Theorem (CLT): sample means will be approximately normally distributed, enabling z-tests and t-tests regardless of the population's exact shape.

**Console output:**
```
=== Sample drawn: n = 200 ===
Sample — Hours_Studied mean  : 19.66
Sample — Sleep_Hours mean    : 7.085
Sample — Previous_Scores mean: 76.68

Sample — Gender distribution:
Female   Male
    86    114

Sample — Peer_Influence distribution:
Negative  Neutral  Positive
      35       87       78
```

**Population vs. Sample comparison:**

| Measure | Population (n=6,607) | Sample (n=200) |
|---------|:--------------------:|:--------------:|
| Mean Hours Studied | 19.98 | **19.66** |
| Mean Sleep Hours | 7.03 | **7.09** |
| Mean Previous Scores | 75.07 | **76.68** |
| % Female | 42.3% | **43.0%** |
| % Positive Peer Influence | 39.9% | **39.0%** |

> The sample means are very close to the population means, confirming a **representative sample**.

![Section 3 — Population vs. Sample Means](C:\Users\iomar\.gemini\antigravity\brain\9646e3e2-3869-42ba-9fea-7c1cc969cc34\Section3_Plot4_Sampling_PopulationVsSampleMeans.png)

---

## Section 3 — Research Questions

### RQ 1 — One-Sample t-Test: Mean Hours Studied

> **"Is the average number of hours studied per day by students significantly greater than 19 hours?"**

**Hypotheses:**
- **H₀:** μ_hours = 19
- **H₁:** μ_hours > 19 (right-tailed, one-sided)

**Test:** One-sample **t-test** — population σ is unknown; sample SD is used.

**Console output:**
```
============================================================
 RQ 1 — One-Sample t-Test: Hours Studied
 H0: mu_hours = 19    H1: mu_hours > 19
============================================================

--- Key Values ---
Sample mean  : 19.66
t-statistic  : 1.5527
Degrees of f.: 199
p-value      : 0.061
95% CI lower : 18.958 (one-sided)
DECISION: Fail to reject H0 — No evidence that mean hours studied > 19
```

**Results summary:**

| Statistic | Value |
|-----------|------:|
| Sample mean | 19.66 hrs |
| t-statistic | 1.5527 |
| Degrees of freedom | 199 |
| p-value | 0.061 |
| 95% CI lower bound | 18.958 |

**Interpretation:**
The sample mean (19.66 hrs) is slightly above the hypothesised value of 19, and the t-statistic is positive, indicating the sample leans toward H₁. However, the **p-value = 0.061 > 0.05**, so we **fail to reject H₀** at the 5% significance level. There is insufficient evidence to conclude that students study more than 19 hours on average.

> [!NOTE]
> The result is borderline (p = 0.061). With a larger sample, this could become significant. The 95% CI lower bound of 18.958 also suggests the true mean could in fact be below 19.

![RQ1 — t-Test: Hours Studied](C:\Users\iomar\.gemini\antigravity\brain\9646e3e2-3869-42ba-9fea-7c1cc969cc34\Section4_RQ1_Plot5_TTest_HoursStudied.png)

---

### RQ 2 — One-Sample Z-Test: Mean Previous Scores

> **"Is the average previous score of students equal to 72?"**

**Hypotheses:**
- **H₀:** μ_prev = 72
- **H₁:** μ_prev ≠ 72 (two-tailed)

**Test:** One-sample **Z-test** — the full-dataset SD (14.40) is treated as the known population σ.

**Console output:**
```
============================================================
 RQ 2 — One-Sample Z-Test: Previous Scores
 H0: mu_prev = 72    H1: mu_prev != 72
============================================================
Population SD (Previous_Scores): 14.4

--- Key Values ---
Sample mean  : 76.68
Z-statistic  : 4.5963
p-value      : 0
95% CI       : 74.684 to 78.676
DECISION: Reject H0 — Mean previous score != 72
```

**Results summary:**

| Statistic | Value |
|-----------|------:|
| Sample mean | 76.68 |
| Population SD (σ) | 14.40 |
| Z-statistic | 4.5963 |
| p-value | ≈ 0.000 |
| 95% CI | [74.684, 78.676] |

**Interpretation:**
The Z-statistic of **4.60** is far into the right tail and well beyond the critical value of ±1.96. The **p-value ≈ 0** provides overwhelming evidence to **reject H₀**. The true population mean of Previous Scores is significantly different from 72 — students in this dataset score considerably higher (mean ≈ 76.68). The 95% CI [74.68, 78.68] does not contain 72, confirming this conclusion.

![RQ2 — Z-Test: Previous Scores](C:\Users\iomar\.gemini\antigravity\brain\9646e3e2-3869-42ba-9fea-7c1cc969cc34\Section4_RQ2_Plot6_ZTest_PreviousScores.png)

---

### RQ 3 — 95% Confidence Intervals for All Quantitative Variables

> **"What are the 95% confidence intervals for the mean Hours Studied, Sleep Hours, and Previous Scores?"**

**Formula (t-distribution, σ unknown):**
```
CI = x̄ ± t(α/2, n−1) × (s / √n)
```

**Console output:**
```
============================================================
 RQ 3 — 95% Confidence Intervals (Quantitative Variables)
============================================================

--- Hours Studied ---
n      : 200
Mean   : 19.66
SD     : 6.011
SE     : 0.4251
95% CI : 18.822 to 20.498

--- Sleep Hours ---
n      : 200
Mean   : 7.085
SD     : 1.445
SE     : 0.1022
95% CI : 6.884 to 7.286

--- Previous Scores ---
n      : 200
Mean   : 76.68
SD     : 14.082
SE     : 0.9957
95% CI : 74.716 to 78.644
```

**Results summary:**

| Variable | n | Mean | SD | SE | 95% CI |
|----------|:-:|-----:|---:|---:|--------|
| Hours Studied | 200 | 19.66 | 6.011 | 0.425 | [18.822 , 20.498] |
| Sleep Hours | 200 | 7.085 | 1.445 | 0.102 | [6.884 , 7.286] |
| Previous Scores | 200 | 76.68 | 14.082 | 0.996 | [74.716 , 78.644] |

**Interpretation:**
- **Hours Studied**: We are 95% confident the true mean hours studied lies between **18.82 and 20.50 hours**.
- **Sleep Hours**: We are 95% confident the true mean sleep hours lies between **6.88 and 7.29 hours** — a narrow interval reflecting low variability.
- **Previous Scores**: We are 95% confident the true mean previous score lies between **74.72 and 78.64**.

![RQ3 — 95% Confidence Intervals](C:\Users\iomar\.gemini\antigravity\brain\9646e3e2-3869-42ba-9fea-7c1cc969cc34\Section4_RQ3_Plot7_ConfidenceIntervals_95pct.png)

---

### RQ 4 — Proportion Test: Positive Peer Influence

> **"Is the proportion of students experiencing positive peer influence significantly greater than 35%?"**

**Hypotheses:**
- **H₀:** p = 0.35
- **H₁:** p > 0.35 (right-tailed)

**Test:** One-proportion **Z-test** via `prop.test()`.

**Console output:**
```
============================================================
 RQ 4 — Proportion Test: Positive Peer Influence
 H0: p_positive = 0.35    H1: p_positive > 0.35
============================================================
Total in sample   : 200
Count 'Positive'  : 78
Sample proportion : 0.39

--- Key Values ---
Sample proportion: 0.39
X-squared        : 1.4066
p-value          : 0.1178
95% CI lower     : 0.3351
DECISION: Fail to reject H0
```

**Results summary:**

| Statistic | Value |
|-----------|------:|
| Sample size | 200 |
| Count "Positive" | 78 |
| Sample proportion | 0.390 (39.0%) |
| X² statistic | 1.4066 |
| p-value | 0.1178 |
| 95% CI lower bound | 0.3351 |

**Interpretation:**
The sample proportion of positive peer influence (39.0%) is above the claimed 35%, but the **p-value = 0.118 > 0.05**. We **fail to reject H₀** — there is insufficient evidence to conclude that the proportion of students with positive peer influence exceeds 35% in the population.

> [!NOTE]
> The population proportion is actually ~39.9% (from the full dataset). The sample (39.0%) is very close to this, but the test lacks power at n=200 to detect this specific difference from 35% at α=0.05.

![RQ4 — Proportion Test: Peer Influence](C:\Users\iomar\.gemini\antigravity\brain\9646e3e2-3869-42ba-9fea-7c1cc969cc34\Section4_RQ4_Plot8_ProportionTest_PeerInfluence.png)

---

### RQ 5 — Sampling Distribution & CI Plot: Sleep Hours

> **"If we repeatedly sample 100 students, how many of the 95% CIs for mean Sleep Hours contain the true population mean?"**

**Why this question?**
This demonstrates the **Central Limit Theorem** and the **frequentist interpretation** of confidence intervals: in repeated sampling, approximately 95% of intervals should contain the true mean.

**Method:** 50 repeated samples of n=100; 95% CIs built using Z=1.96.

**Console output:**
```
============================================================
 RQ 5 — Sampling Distribution & CI Plot: Sleep Hours
============================================================
Simulated means (first 10):
 [1] 6.91 7.04 7.21 7.11 7.24 6.81 6.84 6.90 7.04 6.92

Grand mean of sample means: 7.006
True population mean      : 7.029
How many CIs contain the true mean? 49 out of 50
```

**Results summary:**

| Metric | Value |
|--------|------:|
| Number of repeated samples | 50 |
| Sample size per repetition | 100 |
| True population mean (μ) | 7.029 hrs |
| Grand mean of sample means | 7.006 hrs |
| CIs containing the true mean | **49 out of 50 (98%)** |

**Interpretation:**
The grand mean of the 50 sample means (7.006) is very close to the true population mean (7.029), confirming CLT in action. **49 out of 50 CIs (98%)** captured the true mean — slightly above the theoretical 95%, which is expected due to random variation with only 50 repetitions. The CI plot below shows the one red interval that missed the true mean.

![RQ5 — Sampling Distribution & CI Plot: Sleep Hours](C:\Users\iomar\.gemini\antigravity\brain\9646e3e2-3869-42ba-9fea-7c1cc969cc34\Section4_RQ5_Plot9_SamplingDistribution_and_CIPlot_SleepHours.png)

---

### BONUS — Z-Score Normality Check: Hours Studied

> **"Does the distribution of Hours Studied in the sample follow a normal distribution, based on the 68–95–99.7 rule?"**

**Console output:**
```
============================================================
 BONUS — Z-Score Normality Check: Hours Studied (Sample)
============================================================
Expected under normality: 68% | 95% | 99.7%
Within +/-1 SD: 69.5 %
Within +/-2 SD: 96.5 %
Within +/-3 SD: 99.5 %
```

**Results summary:**

| Band | Observed | Expected (Normal) | Assessment |
|------|:--------:|:-----------------:|:----------:|
| Within ±1 SD | **69.5%** | 68.0% | ✅ Close |
| Within ±2 SD | **96.5%** | 95.0% | ✅ Close |
| Within ±3 SD | **99.5%** | 99.7% | ✅ Close |

**Interpretation:**
All three bands are very close to the expected percentages under a perfect normal distribution. The Z-score histogram (left plot) shows the data clustering tightly around zero with a bell-shaped curve matching the standard normal. The Q-Q plot (right) shows points closely following the diagonal reference line. We conclude that **Hours Studied is approximately normally distributed** in this sample.

![Bonus — Z-Score Normality Check: Hours Studied](C:\Users\iomar\.gemini\antigravity\brain\9646e3e2-3869-42ba-9fea-7c1cc969cc34\Section5_Bonus_Plot10_ZScore_NormalityCheck_HoursStudied.png)

---

## Summary of All Research Questions & Results

| # | Research Question | Test | p-value | Decision |
|---|-------------------|------|:-------:|----------|
| **RQ1** | Mean Hours Studied > 19? | One-sample t-test (right-tailed) | 0.061 | **Fail to Reject H₀** |
| **RQ2** | Mean Previous Scores = 72? | One-sample Z-test (two-tailed) | ≈ 0.000 | **Reject H₀** |
| **RQ3** | 95% CIs for all 3 quantitative vars | t-distribution CI formula | — | CIs computed ✅ |
| **RQ4** | Proportion Positive Peer Influence > 35%? | One-proportion Z-test | 0.118 | **Fail to Reject H₀** |
| **RQ5** | Sampling distribution of Sleep Hours CIs | Loop + CI plot | — | 49/50 CIs captured μ ✅ |
| **Bonus** | Hours Studied normally distributed? | Z-score 68–95–99.7 rule | — | **Approximately Normal** ✅ |

---

## Required Packages

```r
install.packages(c("dplyr", "gtsummary", "flextable", "BSDA", "openintro"))
```

| Package | Used For |
|---------|----------|
| `dplyr` | Data subsetting and filtering |
| `gtsummary` | Publication-ready Table 1 |
| `flextable` | Export Table 1 to Word |
| `BSDA` | One-sample Z-test (RQ2) |
| `openintro` | CI plot function in RQ5 (optional — base-R fallback available) |

---

## Exported Files

| File | Description |
|------|-------------|
| `Table1_Descriptive_Statistics.docx` | Publication-ready summary table (Word) |
| `sample_200.rda` | Saved sample of n=200 for reproducibility |
| `plots/Section2_Plot1_Descriptive_Histograms_Quantitative.png` | Histograms — quantitative variables |
| `plots/Section2_Plot2_Descriptive_BarCharts_Categorical.png` | Bar charts — categorical variables |
| `plots/Section2_Plot3_Descriptive_Boxplots.png` | Boxplots — quantitative variables |
| `plots/Section3_Plot4_Sampling_PopulationVsSampleMeans.png` | Population vs. sample means |
| `plots/Section4_RQ1_Plot5_TTest_HoursStudied.png` | t-test visual — RQ1 |
| `plots/Section4_RQ2_Plot6_ZTest_PreviousScores.png` | Z-test normal curve — RQ2 |
| `plots/Section4_RQ3_Plot7_ConfidenceIntervals_95pct.png` | CI forest plot — RQ3 |
| `plots/Section4_RQ4_Plot8_ProportionTest_PeerInfluence.png` | Proportion bars — RQ4 |
| `plots/Section4_RQ5_Plot9_SamplingDistribution_and_CIPlot_SleepHours.png` | Sampling dist. + CI plot — RQ5 |
| `plots/Bonus_Plot10_ZScore_NormalityCheck_HoursStudied.png` | Z-score histogram + Q-Q plot — Bonus |

---

*Report generated: 2026-04-10 | EUI Statistics Project | R version 4.5.2*
