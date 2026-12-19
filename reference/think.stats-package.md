# Tutorials for Think Stats, in R

The think.stats package provides interactive tutorials on exploratory
data analysis, distributions, estimation, hypothesis testing, and
regression, done in R.

## Details

A collection of interactive tutorials, one per chapter, accompanying
*Think Stats: Exploratory Data Analysis in Python* by Allen B. Downey.
Tutorials are built with the learnr2 package: Quarto documents rendered
to static web pages. Students do the work in their own `analysis.qmd`,
using AI, and submit evidence of each step.

## Tutorials

- **Exploratory Data Analysis** (exploratory-data-analysis): Chapter 1 —
  the NSFG, codebook validation, data cleaning, unit transformation,
  mean, variance, and standard deviation

- **Distributions** (distributions): Chapter 2 — frequency tables, mode,
  skew, outliers, effect size, pooled standard deviation, Cohen's effect
  size

- **Probability Mass Functions** (probability-mass-functions): Chapter 3
  — PMFs, normalizing, the mean and variance of a PMF, the class size
  paradox, comparing first babies and others

- **Cumulative Distribution Functions** (cumulative-distributions):
  Chapter 4 — percentile ranks and percentiles, CDFs and their inverse,
  robust percentile-based statistics, comparing distributions with CDFs

- **Modeling Distributions** (modeling-distributions): Chapter 5 —
  binomial, Poisson, and exponential models of skeet hits and hockey
  goals; normal and lognormal models of pumpkin, birth, and adult
  weights

- **Probability Density Functions** (probability-density-functions):
  Chapter 6 — probability density, area under a PDF, the exponential
  PDF, kernel density estimation, the distribution framework

- **Relationships Between Variables** (relationships): Chapter 7 —
  scatter plots, overplotting and jittering, decile plots, standard
  scores, Pearson correlation, correlation matrices, rank (Spearman)
  correlation, correlation and causation

- **Estimation** (estimation): Chapter 8 — estimators, consistency,
  bias, mean squared error, robustness, biased and unbiased variance,
  sampling distributions, parametric resampling, standard error,
  confidence intervals, sources of error

- **Hypothesis Testing** (hypothesis-testing): Chapter 9 — test
  statistics, null hypotheses, permutation, p-values, statistical
  significance, the chi-squared statistic

- **Least Squares** (least-squares): Chapter 10 — least squares fits,
  residuals, MSE, the coefficient of determination, bootstrapping a
  slope, and transforming a variable

- **Multiple Regression** (multiple-regression): Chapter 11 — multiple
  regression, coefficients and R-squared, correlated explanatory
  variables, logistic regression, control variables, quadratic terms

- **Time Series Analysis** (time-series-analysis): Chapter 12 — moving
  averages, seasonal decomposition, training and test series, MAPE,
  autocorrelation, autoregression, moving-average models, ARIMA
  forecasts with intervals

- **Survival Analysis** (survival-analysis): Chapter 13 — survival
  functions, hazard and cumulative hazard functions, cohorts, sampling
  weights and the weighted bootstrap, censored data, Kaplan-Meier
  estimation, resampled survival curves

- **Analytic Methods** (analytic-methods): Chapter 14 — normal
  probability plots, sums, means, and differences of normal
  distributions, standard errors, the Central Limit Theorem, analytic
  tests of a correlation and a difference in means

## Running Tutorials

To run a tutorial, use:
`learnr2::run_tutorial(name = "tutorial_name", package = "think.stats")`

## See also

Useful links:

- <https://learnr2-tutorials.github.io/think.stats/>

- <https://github.com/learnr2-tutorials/think.stats>

- Report bugs at
  <https://github.com/learnr2-tutorials/think.stats/issues>

## Author

**Maintainer**: David Kane <dave.kane@gmail.com>
([ORCID](https://orcid.org/0000-0002-6660-3934)) \[copyright holder\]
