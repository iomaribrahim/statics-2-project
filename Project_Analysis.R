# =============================================================================
#   STUDENT PERFORMANCE FACTORS — STATISTICS PROJECT
#   EUI | Second Year | Second Term
#   Variables: Gender, Distance_from_Home, Peer_Influence (Categorical)
#              Hours_Studied, Sleep_Hours, Previous_Scores (Quantitative)
# =============================================================================


# ── SKILL.md § 1 ─────────────────────────────────────────────────────────────
#  ENVIRONMENT & WORKING DIRECTORY
# ─────────────────────────────────────────────────────────────────────────────

getwd()
setwd("d:/eui/Second Year/second term/stat project")

# ── Create plots/ folder if it does not exist ─────────────────────────────────
if (!dir.exists("plots")) {
  dir.create("plots")
  cat("Created folder: plots/\n")
} else {
  cat("Folder already exists: plots/\n")
}


# ── SKILL.md § 5 ─────────────────────────────────────────────────────────────
#  LOAD PACKAGES & READ DATA
# ─────────────────────────────────────────────────────────────────────────────

# Install once (comment out after first run)
# install.packages(c("dplyr", "gtsummary", "flextable", "BSDA", "openintro"))

library(dplyr)
library(gtsummary)
library(flextable)
library(BSDA)
# openintro is optional — only used for plot_ci() in RQ5
# If not installed, a base-R version is used automatically
if (requireNamespace("openintro", quietly = TRUE)) {
  library(openintro)
}

# Base-R fallback: draws the same CI plot as openintro::plot_ci()
# Blue  = interval contains the true mean
# Red   = interval misses the true mean
plot_ci_baseR <- function(lo, hi, m) {
  contains <- lo < m & hi > m
  x_pad    <- (max(hi) - min(lo)) * 0.05
  plot(NULL,
    xlim = c(min(lo) - x_pad, max(hi) + x_pad),
    ylim = c(0, length(lo) + 1),
    xlab = "Value", ylab = "Sample #",
    main = ""
  )
  abline(v = m, col = "darkgray", lwd = 2, lty = 2)
  for (i in seq_along(lo)) {
    col_i <- ifelse(contains[i], "royalblue", "red")
    segments(lo[i], i, hi[i], i, col = col_i, lwd = 1.5)
    points((lo[i] + hi[i]) / 2, i, pch = 19, cex = 0.55, col = col_i)
  }
  legend("topright",
    legend = c(
      paste0("Contains true mean (n=", sum(contains), ")"),
      paste0("Misses true mean   (n=", sum(!contains), ")")
    ),
    col = c("royalblue", "red"), lwd = 2, bty = "n", cex = 0.82
  )
}

df <- read.csv("StudentPerformanceFactors.csv")


# =============================================================================
#  SECTION 1 — INTRODUCTION TO THE DATASET
# =============================================================================

# ── SKILL.md § 6 ─────────────────────────────────────────────────────────────
#  DATA EXPLORATION
# ─────────────────────────────────────────────────────────────────────────────

cat("=== Dataset Dimensions ===\n")
dim(df)

cat("\n=== Variable Names ===\n")
names(df)

cat("\n=== Structure ===\n")
str(df)

cat("\n=== First 6 rows ===\n")
head(df)

# ── SKILL.md § 2 ─────────────────────────────────────────────────────────────
#  KEEP ONLY THE 6 SELECTED VARIABLES & CONVERT TYPES
# ─────────────────────────────────────────────────────────────────────────────

project_vars <- c(
  "Gender", "Distance_from_Home", "Peer_Influence",
  "Hours_Studied", "Sleep_Hours", "Previous_Scores"
)

df6 <- df[, project_vars]

cat("\n=== Project Dataset — 6 Variables ===\n")
dim(df6)
head(df6)

df6$Gender             <- factor(df6$Gender)
df6$Distance_from_Home <- factor(df6$Distance_from_Home)
df6$Peer_Influence     <- factor(df6$Peer_Influence)

cat("\n=== Levels of Categorical Variables ===\n")
cat("Gender levels           :", levels(df6$Gender), "\n")
cat("Distance_from_Home levels:", levels(df6$Distance_from_Home), "\n")
cat("Peer_Influence levels   :", levels(df6$Peer_Influence), "\n")

cat("\nTotal number of observations:", nrow(df6), "\n")
cat("Complete cases (no NA)     :", sum(complete.cases(df6)), "\n")


# =============================================================================
#  SECTION 2 — DESCRIPTIVE STATISTICS
# =============================================================================

# ── SKILL.md § 3 — Quantitative ──────────────────────────────────────────────

cat("\n===== DESCRIPTIVE STATISTICS — QUANTITATIVE VARIABLES =====\n")

cat("\n--- Hours Studied ---\n")
cat("Mean  :", mean(df6$Hours_Studied, na.rm = TRUE), "\n")
cat("SD    :", sd(df6$Hours_Studied, na.rm = TRUE), "\n")
cat("Min   :", min(df6$Hours_Studied, na.rm = TRUE), "\n")
cat("Max   :", max(df6$Hours_Studied, na.rm = TRUE), "\n")
cat("Median:", median(df6$Hours_Studied, na.rm = TRUE), "\n")

cat("\n--- Sleep Hours ---\n")
cat("Mean  :", mean(df6$Sleep_Hours, na.rm = TRUE), "\n")
cat("SD    :", sd(df6$Sleep_Hours, na.rm = TRUE), "\n")
cat("Min   :", min(df6$Sleep_Hours, na.rm = TRUE), "\n")
cat("Max   :", max(df6$Sleep_Hours, na.rm = TRUE), "\n")
cat("Median:", median(df6$Sleep_Hours, na.rm = TRUE), "\n")

cat("\n--- Previous Scores ---\n")
cat("Mean  :", mean(df6$Previous_Scores, na.rm = TRUE), "\n")
cat("SD    :", sd(df6$Previous_Scores, na.rm = TRUE), "\n")
cat("Min   :", min(df6$Previous_Scores, na.rm = TRUE), "\n")
cat("Max   :", max(df6$Previous_Scores, na.rm = TRUE), "\n")
cat("Median:", median(df6$Previous_Scores, na.rm = TRUE), "\n")

# ── SKILL.md § 6 — Frequency Tables ──────────────────────────────────────────

cat("\n===== FREQUENCY TABLES — CATEGORICAL VARIABLES =====\n")

cat("\n--- Gender ---\n")
print(table(df6$Gender))
cat("Proportions:\n")
print(round(prop.table(table(df6$Gender)) * 100, 2))

cat("\n--- Distance from Home ---\n")
print(table(df6$Distance_from_Home))
cat("Proportions:\n")
print(round(prop.table(table(df6$Distance_from_Home)) * 100, 2))

cat("\n--- Peer Influence ---\n")
print(table(df6$Peer_Influence))
cat("Proportions:\n")
print(round(prop.table(table(df6$Peer_Influence)) * 100, 2))


# ─────────────────────────────────────────────────────────────────────────────
#  PLOT 1 — Section 2: Descriptive Statistics
#           Histograms of the 3 quantitative variables (population)
# ─────────────────────────────────────────────────────────────────────────────

png("plots/Section2_Plot1_Descriptive_Histograms_Quantitative.png",
    width = 1400, height = 520, res = 120)

par(mfrow = c(1, 3), mar = c(4, 4, 4, 1),
    oma  = c(0, 0, 3, 0))   # outer margin for main title

hist(df6$Hours_Studied,
  main = "Hours Studied\n(Population)", xlab = "Hours",
  col = "#4C72B0", border = "white", freq = FALSE)
lines(density(df6$Hours_Studied, na.rm = TRUE), col = "red", lwd = 2)
abline(v = mean(df6$Hours_Studied, na.rm = TRUE), col = "gold", lwd = 2, lty = 2)
legend("topright", legend = c("Density", "Mean"),
       col = c("red", "gold"), lwd = 2, bty = "n", cex = 0.8)

hist(df6$Sleep_Hours,
  main = "Sleep Hours\n(Population)", xlab = "Hours",
  col = "#55A868", border = "white", freq = FALSE)
lines(density(df6$Sleep_Hours, na.rm = TRUE), col = "red", lwd = 2)
abline(v = mean(df6$Sleep_Hours, na.rm = TRUE), col = "gold", lwd = 2, lty = 2)

hist(df6$Previous_Scores,
  main = "Previous Scores\n(Population)", xlab = "Score",
  col = "#C44E52", border = "white", freq = FALSE)
lines(density(df6$Previous_Scores, na.rm = TRUE), col = "navy", lwd = 2)
abline(v = mean(df6$Previous_Scores, na.rm = TRUE), col = "gold", lwd = 2, lty = 2)

mtext("Section 2 — Descriptive Statistics: Distribution of Quantitative Variables",
      outer = TRUE, cex = 1, font = 2, line = 1)

dev.off()
par(mfrow = c(1, 1))
cat("Saved: plots/Section2_Plot1_Descriptive_Histograms_Quantitative.png\n")


# ─────────────────────────────────────────────────────────────────────────────
#  PLOT 2 — Section 2: Descriptive Statistics
#           Bar charts of the 3 categorical variables (population)
# ─────────────────────────────────────────────────────────────────────────────

png("plots/Section2_Plot2_Descriptive_BarCharts_Categorical.png",
    width = 1400, height = 540, res = 120)

par(mfrow = c(1, 3), mar = c(5, 4, 4, 1),
    oma  = c(0, 0, 3, 0))

gender_pct <- round(prop.table(table(df6$Gender)) * 100, 1)
bp1 <- barplot(gender_pct, main = "Gender\n(Population %)", ylab = "Percentage (%)",
  col = c("#E8A0BF", "#74B3CE"), border = "white",
  ylim = c(0, max(gender_pct) + 12))
text(bp1, gender_pct + 2, paste0(gender_pct, "%"), cex = 0.9, font = 2)

dist_pct <- round(prop.table(table(df6$Distance_from_Home)) * 100, 1)
bp2 <- barplot(dist_pct, main = "Distance from Home\n(Population %)", ylab = "Percentage (%)",
  col = c("#F4A460", "#6BAA75", "#9B8EC4"), border = "white",
  ylim = c(0, max(dist_pct) + 12))
text(bp2, dist_pct + 2, paste0(dist_pct, "%"), cex = 0.9, font = 2)

peer_pct <- round(prop.table(table(df6$Peer_Influence)) * 100, 1)
bp3 <- barplot(peer_pct, main = "Peer Influence\n(Population %)", ylab = "Percentage (%)",
  col = c("#E05C5C", "#A8C5A0", "#5C9BD6"), border = "white",
  ylim = c(0, max(peer_pct) + 12))
text(bp3, peer_pct + 2, paste0(peer_pct, "%"), cex = 0.9, font = 2)

mtext("Section 2 — Descriptive Statistics: Distribution of Categorical Variables",
      outer = TRUE, cex = 1, font = 2, line = 1)

dev.off()
par(mfrow = c(1, 1))
cat("Saved: plots/Section2_Plot2_Descriptive_BarCharts_Categorical.png\n")


# ─────────────────────────────────────────────────────────────────────────────
#  PLOT 3 — Section 2: Descriptive Statistics
#           Boxplots of the 3 quantitative variables
# ─────────────────────────────────────────────────────────────────────────────

png("plots/Section2_Plot3_Descriptive_Boxplots.png",
    width = 1400, height = 540, res = 120)

par(mfrow = c(1, 3), mar = c(4, 4, 4, 1),
    oma  = c(0, 0, 3, 0))

boxplot(df6$Hours_Studied, main = "Hours Studied", ylab = "Hours",
  col = "#4C72B0", border = "navy")
abline(h = mean(df6$Hours_Studied, na.rm = TRUE), col = "red", lwd = 2, lty = 2)
legend("topright", legend = "Mean", col = "red", lwd = 2, bty = "n", cex = 0.8)

boxplot(df6$Sleep_Hours, main = "Sleep Hours", ylab = "Hours",
  col = "#55A868", border = "darkgreen")
abline(h = mean(df6$Sleep_Hours, na.rm = TRUE), col = "red", lwd = 2, lty = 2)

boxplot(df6$Previous_Scores, main = "Previous Scores", ylab = "Score",
  col = "#C44E52", border = "darkred")
abline(h = mean(df6$Previous_Scores, na.rm = TRUE), col = "red", lwd = 2, lty = 2)

mtext("Section 2 — Descriptive Statistics: Boxplots of Quantitative Variables",
      outer = TRUE, cex = 1, font = 2, line = 1)

dev.off()
par(mfrow = c(1, 1))
cat("Saved: plots/Section2_Plot3_Descriptive_Boxplots.png\n")


# ── SKILL.md § 9 & 10 ────────────────────────────────────────────────────────
#  PUBLICATION-READY SUMMARY TABLE & EXPORT TO WORD
# ─────────────────────────────────────────────────────────────────────────────

tbl_summary_project <- df6 %>%
  tbl_summary(
    statistic = list(
      all_continuous()  ~ "{mean} \u00b1 {sd}  [{min}, {max}]",
      all_categorical() ~ "{n} ({p}%)"
    ),
    digits  = list(all_continuous() ~ 2),
    missing = "always"
  ) %>%
  bold_labels()

tbl_summary_project

ft_summary <- as_flex_table(tbl_summary_project, include = everything())
save_as_docx(ft_summary, path = "Table1_Descriptive_Statistics.docx")
cat("\nTable 1 exported to Table1_Descriptive_Statistics.docx\n")


# =============================================================================
#  SECTION 3 — SAMPLING
# =============================================================================

# ── SKILL.md § 4 ─────────────────────────────────────────────────────────────

set.seed(123)
sample_df <- df6[sample(nrow(df6), 200), ]

cat("\n=== Sample drawn: n =", nrow(sample_df), "===\n")
cat("Sample — Hours_Studied mean  :", mean(sample_df$Hours_Studied, na.rm = TRUE), "\n")
cat("Sample — Sleep_Hours mean    :", mean(sample_df$Sleep_Hours, na.rm = TRUE), "\n")
cat("Sample — Previous_Scores mean:", mean(sample_df$Previous_Scores, na.rm = TRUE), "\n")

cat("\nSample — Gender distribution:\n")
print(table(sample_df$Gender))
cat("\nSample — Peer_Influence distribution:\n")
print(table(sample_df$Peer_Influence))

save(sample_df, file = "sample_200.rda")
cat("Sample saved as sample_200.rda\n")


# ─────────────────────────────────────────────────────────────────────────────
#  PLOT 4 — Section 3: Sampling
#           Population vs. Sample means comparison (dot chart)
# ─────────────────────────────────────────────────────────────────────────────

png("plots/Section3_Plot4_Sampling_PopulationVsSampleMeans.png",
    width = 900, height = 600, res = 120)

vars_quant <- c("Hours_Studied", "Sleep_Hours", "Previous_Scores")
pop_means  <- sapply(vars_quant, function(v) mean(df6[[v]], na.rm = TRUE))
samp_means <- sapply(vars_quant, function(v) mean(sample_df[[v]], na.rm = TRUE))

comparison <- data.frame(
  Variable = rep(vars_quant, 2),
  Mean     = c(pop_means, samp_means),
  Source   = rep(c("Population (n=6607)", "Sample (n=200)"), each = 3)
)

par(mar = c(5, 12, 5, 2), oma = c(0, 0, 2, 0))
y_pos  <- c(1, 2, 3, 5, 6, 7)
colors <- ifelse(comparison$Source == "Population (n=6607)", "#4C72B0", "#C44E52")

plot(comparison$Mean, y_pos,
  pch  = 19, cex = 1.8, col = colors,
  xlim = range(comparison$Mean) + c(-5, 5),
  yaxt = "n",
  xlab = "Mean Value",
  main = ""
)
axis(2,
  at = y_pos,
  labels = paste0(comparison$Variable, "\n(", comparison$Source, ")"),
  las = 1, cex.axis = 0.72
)
abline(h = 4, col = "gray80", lty = 3)
legend("bottomright",
  legend = c("Population (n=6607)", "Sample (n=200)"),
  col = c("#4C72B0", "#C44E52"), pch = 19, bty = "n"
)
mtext("Section 3 — Sampling: Population vs. Sample Means (Quantitative Variables)",
      outer = TRUE, cex = 1, font = 2, line = 0.5)

dev.off()
par(mar = c(5, 4, 4, 2))
cat("Saved: plots/Section3_Plot4_Sampling_PopulationVsSampleMeans.png\n")


# =============================================================================
#  SECTION 4 — RESEARCH QUESTIONS & ANALYSIS
# =============================================================================

# ─────────────────────────────────────────────────────────────────────────────
#  RQ 1: One-sample t-test — Hours Studied > 19?
#        SKILL.md § 16 & 17
# ─────────────────────────────────────────────────────────────────────────────

cat("\n\n")
cat("============================================================\n")
cat(" RQ 1 — One-Sample t-Test: Hours Studied\n")
cat(" H0: mu_hours = 19    H1: mu_hours > 19\n")
cat("============================================================\n")

rq1_result <- t.test(sample_df$Hours_Studied,
  mu = 19, alternative = "greater", conf.level = 0.95)
rq1_result

cat("\n--- Key Values ---\n")
cat("Sample mean  :", round(rq1_result$estimate, 3), "\n")
cat("t-statistic  :", round(rq1_result$statistic, 4), "\n")
cat("Degrees of f.:", rq1_result$parameter, "\n")
cat("p-value      :", round(rq1_result$p.value, 4), "\n")
cat("95% CI lower :", round(rq1_result$conf.int[1], 3), "(one-sided)\n")

if (rq1_result$p.value < 0.05) {
  cat("DECISION: Reject H0 — Mean hours studied > 19\n")
} else {
  cat("DECISION: Fail to reject H0 — No evidence that mean hours studied > 19\n")
}


# ─────────────────────────────────────────────────────────────────────────────
#  PLOT 5 — Section 4 / RQ1: One-sample t-Test (Testing Population Mean)
#           Histogram with H0 reference line and sample mean
# ─────────────────────────────────────────────────────────────────────────────

png("plots/Section4_RQ1_Plot5_TTest_HoursStudied.png",
    width = 900, height = 600, res = 120)

par(mar = c(6, 4, 5, 2), oma = c(0, 0, 2, 0))

hist(sample_df$Hours_Studied,
  main  = "Distribution of Hours Studied (Sample n=200)",
  xlab  = "Hours Studied",
  col   = "#4C72B080",
  border = "white",
  freq  = FALSE,
  xlim  = c(0, 45)
)
lines(density(sample_df$Hours_Studied, na.rm = TRUE), col = "#4C72B0", lwd = 2)
abline(v = 19,                    col = "red",       lwd = 2, lty = 2)
abline(v = rq1_result$estimate,   col = "darkgreen", lwd = 2, lty = 1)
legend("topright",
  legend = c("H\u2080: \u03bc = 19",
             paste0("Sample mean = ", round(rq1_result$estimate, 2))),
  col = c("red", "darkgreen"), lwd = 2, lty = c(2, 1), bty = "n"
)
mtext(
  paste0("t = ", round(rq1_result$statistic, 3),
         "  |  p-value = ", round(rq1_result$p.value, 4),
         "  |  ",
         ifelse(rq1_result$p.value < 0.05, "Reject H\u2080", "Fail to Reject H\u2080")),
  side = 1, line = 4.5, cex = 0.85, col = "gray30"
)
mtext("Section 4 \u2014 RQ1: Testing a Population Mean (One-Sample t-Test)",
      outer = TRUE, cex = 1, font = 2, line = 0.5)

dev.off()
par(mar = c(5, 4, 4, 2))
cat("Saved: plots/Section4_RQ1_Plot5_TTest_HoursStudied.png\n")


# ─────────────────────────────────────────────────────────────────────────────
#  RQ 2: One-sample Z-test — Previous Scores = 72?
#        SKILL.md § 15
# ─────────────────────────────────────────────────────────────────────────────

cat("\n\n")
cat("============================================================\n")
cat(" RQ 2 — One-Sample Z-Test: Previous Scores\n")
cat(" H0: mu_prev = 72    H1: mu_prev != 72\n")
cat("============================================================\n")

pop_sd_prev <- sd(df6$Previous_Scores, na.rm = TRUE)
cat("Population SD (Previous_Scores):", round(pop_sd_prev, 3), "\n\n")

rq2_result <- z.test(sample_df$Previous_Scores,
  mu = 72, sigma.x = pop_sd_prev,
  conf.level = 0.95, alternative = "two.sided"
)
rq2_result

cat("\n--- Key Values ---\n")
cat("Sample mean  :", round(rq2_result$estimate, 3), "\n")
cat("Z-statistic  :", round(rq2_result$statistic, 4), "\n")
cat("p-value      :", round(rq2_result$p.value, 4), "\n")
cat("95% CI       :", round(rq2_result$conf.int[1], 3), "to",
    round(rq2_result$conf.int[2], 3), "\n")

if (rq2_result$p.value < 0.05) {
  cat("DECISION: Reject H0 — Mean previous score != 72\n")
} else {
  cat("DECISION: Fail to reject H0 — No significant difference from 72\n")
}


# ─────────────────────────────────────────────────────────────────────────────
#  PLOT 6 — Section 4 / RQ2: Z-Test — Checking Normal Distribution via Z-Scores
#           Standard Normal curve with shaded rejection regions
# ─────────────────────────────────────────────────────────────────────────────

png("plots/Section4_RQ2_Plot6_ZTest_PreviousScores.png",
    width = 900, height = 600, res = 120)

z_stat  <- as.numeric(rq2_result$statistic)
z_crit  <- 1.96
x_range <- seq(-4, 4, length.out = 500)

par(mar = c(6, 4, 5, 2), oma = c(0, 0, 2, 0))

plot(x_range, dnorm(x_range),
  type = "l", lwd = 2,
  main = "Z-Test — Previous Scores (Two-Sided, H\u2080: \u03bc = 72)",
  xlab = "Z-value", ylab = "Density", col = "gray40"
)

x_right <- x_range[x_range >= z_crit]
polygon(c(z_crit, x_right, max(x_range)), c(0, dnorm(x_right), 0),
        col = "#E05C5C60", border = NA)

x_left <- x_range[x_range <= -z_crit]
polygon(c(min(x_range), x_left, -z_crit), c(0, dnorm(x_left), 0),
        col = "#E05C5C60", border = NA)

abline(v =  z_stat, col = "darkblue", lwd = 2, lty = 1)
abline(v = -z_crit, col = "red",      lwd = 1.5, lty = 2)
abline(v =  z_crit, col = "red",      lwd = 1.5, lty = 2)

legend("topright",
  legend = c(paste0("Z-statistic = ", round(z_stat, 3)),
             "Critical values \u00b11.96",
             "Rejection region (5%)"),
  col = c("darkblue", "red", "#E05C5C60"),
  lwd = c(2, 1.5, 8), lty = c(1, 2, 1), bty = "n", cex = 0.85
)
mtext(
  paste0("p-value = ", round(rq2_result$p.value, 4), "  |  ",
         ifelse(rq2_result$p.value < 0.05, "Reject H\u2080", "Fail to Reject H\u2080")),
  side = 1, line = 4.5, cex = 0.85, col = "gray30"
)
mtext("Section 4 \u2014 RQ2: Checking Normal Distribution via Z-Scores (One-Sample Z-Test)",
      outer = TRUE, cex = 1, font = 2, line = 0.5)

dev.off()
par(mar = c(5, 4, 4, 2))
cat("Saved: plots/Section4_RQ2_Plot6_ZTest_PreviousScores.png\n")


# ─────────────────────────────────────────────────────────────────────────────
#  RQ 3: 95% Confidence Intervals — all 3 quantitative variables
#        SKILL.md § 13
# ─────────────────────────────────────────────────────────────────────────────

cat("\n\n")
cat("============================================================\n")
cat(" RQ 3 — 95% Confidence Intervals (Quantitative Variables)\n")
cat("============================================================\n")

ci_95 <- function(x, label) {
  x  <- na.omit(x)
  n  <- length(x)
  m  <- mean(x)
  s  <- sd(x)
  ci <- m + qt(c(0.025, 0.975), n - 1) * s / sqrt(n)
  cat("\n---", label, "---\n")
  cat("n      :", n, "\n")
  cat("Mean   :", round(m, 3), "\n")
  cat("SD     :", round(s, 3), "\n")
  cat("SE     :", round(s / sqrt(n), 4), "\n")
  cat("95% CI :", round(ci[1], 3), "to", round(ci[2], 3), "\n")
  return(list(mean = m, lower = ci[1], upper = ci[2]))
}

ci_h <- ci_95(sample_df$Hours_Studied,   "Hours Studied")
ci_s <- ci_95(sample_df$Sleep_Hours,     "Sleep Hours")
ci_p <- ci_95(sample_df$Previous_Scores, "Previous Scores")


# ─────────────────────────────────────────────────────────────────────────────
#  PLOT 7 — Section 4 / RQ3: Constructing 95% Confidence Intervals
#           Forest-style CI plot for all 3 quantitative variables
# ─────────────────────────────────────────────────────────────────────────────

png("plots/Section4_RQ3_Plot7_ConfidenceIntervals_95pct.png",
    width = 1400, height = 520, res = 120)

par(mfrow = c(1, 3), mar = c(5, 5, 5, 2),
    oma  = c(0, 0, 3, 0))

plot_ci_bar <- function(mean_val, lower, upper, label, col) {
  margin <- (upper - lower) * 0.6
  plot(mean_val, 1,
    pch  = 19, cex = 1.5, col = col,
    xlim = c(lower - margin, upper + margin),
    ylim = c(0.5, 1.6),
    yaxt = "n", xlab = "Value", ylab = "",
    main = paste0("95% CI\n", label)
  )
  segments(lower, 1, upper, 1, col = col, lwd = 3)
  segments(lower, 0.92, lower, 1.08, col = col, lwd = 2)
  segments(upper, 0.92, upper, 1.08, col = col, lwd = 2)
  text(lower,    1.22, round(lower, 2),                     cex = 0.82)
  text(mean_val, 1.38, paste0("mean = ", round(mean_val, 2)), cex = 0.85, font = 2)
  text(upper,    1.22, round(upper, 2),                     cex = 0.82)
}

plot_ci_bar(ci_h$mean, ci_h$lower, ci_h$upper, "Hours Studied",   "#4C72B0")
plot_ci_bar(ci_s$mean, ci_s$lower, ci_s$upper, "Sleep Hours",     "#55A868")
plot_ci_bar(ci_p$mean, ci_p$lower, ci_p$upper, "Previous Scores", "#C44E52")

mtext("Section 4 \u2014 RQ3: Constructing 95% Confidence Intervals (Mean)",
      outer = TRUE, cex = 1, font = 2, line = 1)

dev.off()
par(mfrow = c(1, 1))
cat("Saved: plots/Section4_RQ3_Plot7_ConfidenceIntervals_95pct.png\n")


# ─────────────────────────────────────────────────────────────────────────────
#  RQ 4: Proportion test — Positive peer influence > 35%?
#        SKILL.md § 6 + prop.test
# ─────────────────────────────────────────────────────────────────────────────

cat("\n\n")
cat("============================================================\n")
cat(" RQ 4 — Proportion Test: Positive Peer Influence\n")
cat(" H0: p_positive = 0.35    H1: p_positive > 0.35\n")
cat("============================================================\n")

n_total    <- sum(!is.na(sample_df$Peer_Influence))
n_positive <- sum(sample_df$Peer_Influence == "Positive", na.rm = TRUE)

cat("Total in sample   :", n_total, "\n")
cat("Count 'Positive'  :", n_positive, "\n")
cat("Sample proportion :", round(n_positive / n_total, 4), "\n\n")

rq4_result <- prop.test(
  x = n_positive, n = n_total, p = 0.35,
  alternative = "greater", conf.level = 0.95, correct = FALSE
)
rq4_result

cat("\n--- Key Values ---\n")
cat("Sample proportion:", round(rq4_result$estimate, 4), "\n")
cat("X-squared        :", round(rq4_result$statistic, 4), "\n")
cat("p-value          :", round(rq4_result$p.value, 4), "\n")
cat("95% CI lower     :", round(rq4_result$conf.int[1], 4), "\n")

if (rq4_result$p.value < 0.05) {
  cat("DECISION: Reject H0 — Proportion of 'Positive' influence > 35%\n")
} else {
  cat("DECISION: Fail to reject H0\n")
}


# ─────────────────────────────────────────────────────────────────────────────
#  PLOT 8 — Section 4 / RQ4: Testing Proportions
#           Peer influence breakdown + H0 vs. observed proportion
# ─────────────────────────────────────────────────────────────────────────────

png("plots/Section4_RQ4_Plot8_ProportionTest_PeerInfluence.png",
    width = 1200, height = 580, res = 120)

par(mfrow = c(1, 2), mar = c(6, 4, 5, 2),
    oma  = c(0, 0, 3, 0))

peer_counts <- table(sample_df$Peer_Influence)
peer_pct_s  <- round(prop.table(peer_counts) * 100, 1)

bp <- barplot(peer_pct_s,
  main  = "Peer Influence Distribution\n(Sample n=200)",
  ylab  = "Percentage (%)",
  col   = c("#E05C5C", "#A8C5A0", "#5C9BD6"),
  border = "white", ylim = c(0, 60)
)
text(bp, peer_pct_s + 2, paste0(peer_pct_s, "%"), font = 2, cex = 0.9)
abline(h = 35, col = "red", lwd = 2, lty = 2)
legend("topright", legend = "H\u2080: p = 35%", col = "red", lwd = 2, lty = 2, bty = "n")

obs_prop <- round(rq4_result$estimate * 100, 1)
barplot(
  c(35, obs_prop),
  names.arg = c("H\u2080 Claim (35%)", paste0("Observed (", obs_prop, "%)")),
  main  = "H\u2080 Claimed vs. Observed\nProportion (Positive Influence)",
  ylab  = "Percentage (%)",
  col   = c("#E05C5C80", "#5C9BD6"),
  border = "white", ylim = c(0, 60)
)
mtext(
  paste0("p-value = ", round(rq4_result$p.value, 4), "  |  ",
         ifelse(rq4_result$p.value < 0.05, "Reject H\u2080", "Fail to Reject H\u2080")),
  side = 1, line = 4.5, cex = 0.82, col = "gray30"
)
mtext("Section 4 \u2014 RQ4: Testing Proportions (Positive Peer Influence > 35%)",
      outer = TRUE, cex = 1, font = 2, line = 1)

dev.off()
par(mfrow = c(1, 1))
cat("Saved: plots/Section4_RQ4_Plot8_ProportionTest_PeerInfluence.png\n")


# ─────────────────────────────────────────────────────────────────────────────
#  RQ 5: Sampling distribution of mean Sleep_Hours
#        50 repeated samples (n = 100 each) + CI plot
#        SKILL.md § 12 & 14
# ─────────────────────────────────────────────────────────────────────────────

cat("\n\n")
cat("============================================================\n")
cat(" RQ 5 — Sampling Distribution & CI Plot: Sleep Hours\n")
cat("============================================================\n")

population_sleep <- df6$Sleep_Hours
samp_mean_sleep  <- rep(NA, 50)
samp_sd_sleep    <- rep(NA, 50)
n_rep            <- 100

set.seed(42)
for (i in 1:50) {
  s                  <- sample(population_sleep, n_rep)
  samp_mean_sleep[i] <- mean(s)
  samp_sd_sleep[i]   <- sd(s)
}

cat("Simulated means (first 10):\n")
print(round(samp_mean_sleep[1:10], 3))
cat("Grand mean of sample means:", round(mean(samp_mean_sleep), 3), "\n")
cat("True population mean      :", round(mean(population_sleep, na.rm = TRUE), 3), "\n")

lower_sleep     <- samp_mean_sleep - 1.96 * samp_sd_sleep / sqrt(n_rep)
upper_sleep     <- samp_mean_sleep + 1.96 * samp_sd_sleep / sqrt(n_rep)
true_mean_sleep <- mean(population_sleep, na.rm = TRUE)

cat("How many CIs contain the true mean?",
    sum(lower_sleep < true_mean_sleep & upper_sleep > true_mean_sleep),
    "out of 50\n")


# ─────────────────────────────────────────────────────────────────────────────
#  PLOT 9 — Section 4 / RQ5: Constructing 95% CI — Repeated Sampling
#           Left: Sampling distribution histogram
#           Right: CI plot for 50 samples
# ─────────────────────────────────────────────────────────────────────────────

png("plots/Section4_RQ5_Plot9_SamplingDistribution_and_CIPlot_SleepHours.png",
    width = 1400, height = 580, res = 120)

par(mfrow = c(1, 2), mar = c(5, 4, 5, 2),
    oma  = c(0, 0, 3, 0))

# Left: sampling distribution
hist(samp_mean_sleep,
  main  = "Sampling Distribution of\nMean Sleep Hours (50 samples)",
  xlab  = "Sample Mean",
  col   = "#55A86880", border = "white", freq = FALSE
)
lines(density(samp_mean_sleep), col = "#55A868", lwd = 2)
abline(v = true_mean_sleep,         col = "red",  lwd = 2, lty = 2)
abline(v = mean(samp_mean_sleep),   col = "navy", lwd = 2, lty = 1)
legend("topright",
  legend = c(paste0("True \u03bc = ", round(true_mean_sleep, 3)),
             paste0("Grand mean = ", round(mean(samp_mean_sleep), 3))),
  col = c("red", "navy"), lwd = 2, lty = c(2, 1), bty = "n", cex = 0.82
)

# Right: CI plot — uses openintro if installed, base-R fallback otherwise
if (exists("plot_ci")) {
  plot_ci(lower_sleep, upper_sleep, true_mean_sleep)
} else {
  plot_ci_baseR(lower_sleep, upper_sleep, true_mean_sleep)
}
title(
  main = "95% CIs from 50 Repeated Samples\n(n=100 each, Sleep Hours)",
  sub  = "Red intervals miss the true population mean"
)

mtext("Section 4 \u2014 RQ5: Constructing 95% CI \u2014 Sampling Distribution (Sleep Hours)",
      outer = TRUE, cex = 1, font = 2, line = 1)

dev.off()
par(mfrow = c(1, 1))
cat("Saved: plots/Section4_RQ5_Plot9_SamplingDistribution_and_CIPlot_SleepHours.png\n")


# ─────────────────────────────────────────────────────────────────────────────
#  BONUS — Z-score normality check for Hours_Studied
#          SKILL.md § 15 concept — Z = (x - mu) / sigma
# ─────────────────────────────────────────────────────────────────────────────

cat("\n\n")
cat("============================================================\n")
cat(" BONUS — Z-Score Normality Check: Hours Studied (Sample)\n")
cat("============================================================\n")

mu_h <- mean(sample_df$Hours_Studied, na.rm = TRUE)
sd_h <- sd(sample_df$Hours_Studied, na.rm = TRUE)

z_scores_hours <- (sample_df$Hours_Studied - mu_h) / sd_h

within_1sd <- sum(abs(z_scores_hours) <= 1, na.rm = TRUE) / length(z_scores_hours) * 100
within_2sd <- sum(abs(z_scores_hours) <= 2, na.rm = TRUE) / length(z_scores_hours) * 100
within_3sd <- sum(abs(z_scores_hours) <= 3, na.rm = TRUE) / length(z_scores_hours) * 100

cat("Expected under normality: 68% | 95% | 99.7%\n")
cat("Within +/-1 SD:", round(within_1sd, 1), "%\n")
cat("Within +/-2 SD:", round(within_2sd, 1), "%\n")
cat("Within +/-3 SD:", round(within_3sd, 1), "%\n")


# ─────────────────────────────────────────────────────────────────────────────
#  PLOT 10 — Bonus: Z-Score Normality Check
#            Left:  Z-score histogram + normal curve + SD bands
#            Right: Q-Q plot
# ─────────────────────────────────────────────────────────────────────────────

png("plots/Bonus_Plot10_ZScore_NormalityCheck_HoursStudied.png",
    width = 1300, height = 580, res = 120)

par(mfrow = c(1, 2), mar = c(5, 4, 5, 2),
    oma  = c(0, 0, 3, 0))

# Left: Z-score histogram
hist(z_scores_hours,
  main  = "Z-Scores of Hours Studied\n(Sample n=200)",
  xlab  = "Z-score",
  col   = "#4C72B080", border = "white",
  freq  = FALSE, xlim = c(-4, 4)
)
curve(dnorm(x), add = TRUE, col = "red", lwd = 2)
abline(v = c(-1,  1), col = "orange", lwd = 1.5, lty = 2)
abline(v = c(-2,  2), col = "red",    lwd = 1.5, lty = 3)
legend("topright",
  legend = c("Standard Normal", "\u00b11 SD (68%)", "\u00b12 SD (95%)"),
  col    = c("red", "orange", "red"),
  lwd    = c(2, 1.5, 1.5), lty = c(1, 2, 3),
  bty    = "n", cex = 0.82
)

# Right: Q-Q plot
qqnorm(z_scores_hours,
  main = "Q-Q Plot: Hours Studied Z-Scores",
  col  = "#4C72B0", pch = 19, cex = 0.7
)
qqline(z_scores_hours, col = "red", lwd = 2)
legend("topleft", legend = "Normal reference line",
       col = "red", lwd = 2, bty = "n", cex = 0.85)

mtext("Bonus \u2014 Z-Score Normality Check (Hours Studied, Sample n=200)",
      outer = TRUE, cex = 1, font = 2, line = 1)

dev.off()
par(mfrow = c(1, 1))
cat("Saved: plots/Bonus_Plot10_ZScore_NormalityCheck_HoursStudied.png\n")


# =============================================================================
#  SUMMARY — files saved
# =============================================================================

cat("\n\n=== ALL PLOTS EXPORTED ===\n")
cat("Folder : plots/\n")
cat("Files  :\n")
for (f in list.files("plots", full.names = FALSE)) cat(" -", f, "\n")


# =============================================================================
#  SESSION INFO
# =============================================================================

cat("\n=== Session Info ===\n")
sessionInfo()
