<!-- README.md is generated from README.Rmd. Please edit that file -->

# Think Stats Tutorials, in R

<!-- badges: start -->
[![R build status](https://github.com/learnr2-tutorials/think.stats/workflows/R-CMD-check/badge.svg)](https://github.com/learnr2-tutorials/think.stats/actions)
<!-- badges: end -->

Package website: <https://learnr2-tutorials.github.io/think.stats/>

## About this package

**think.stats** is a collection of tutorials, one per chapter, accompanying [*Think Stats: Exploratory Data Analysis in Python*](https://allendowney.github.io/ThinkStats/) (3rd edition) by Allen B. Downey. The book teaches Python; **these tutorials teach the same ideas in R**. Students work through each chapter's ideas, using AI to build an analysis in their own Quarto document. Built with **[learnr2](https://github.com/PPBDS/learnr2)**: each tutorial is a Quarto document rendered to a static web page.

The tutorials use sentences and figures from the book, some adapted, under its [CC BY-NC-SA 4.0 license](https://creativecommons.org/licenses/by-nc-sa/4.0/). That material may not be used commercially, and stays under the same license. The book's Python code is not copied. Everything else in the package is MIT licensed.

## Installation

Install the development version from [GitHub](https://github.com/) with:

``` r
remotes::install_github("learnr2-tutorials/think.stats", dependencies = TRUE)
```

This also installs **learnr2** from CRAN and every package the tutorials use. Rendering a tutorial requires the [Quarto CLI](https://quarto.org/docs/get-started/). The tutorials assume students already know the tidyverse and **ggplot2**, for example from the first eight tutorials of [**wickham.r4ds**](https://github.com/learnr2-tutorials/wickham.r4ds).

## Suggested paths

The book suggests no particular path. Its chapters build on each other, and most use the same survey data, introduced in Chapter 1. There is one tutorial per chapter, so each of these is also a path through the tutorials.

- **A full course:** the tutorials in order, Chapters 1 to 14.
- **Distributions and inference:** Chapters 1 to 9.
- **Regression:** Chapters 1 to 4, then 7, 10, and 11.

Chapter 1's tutorial introduces the National Survey of Family Growth data that many later tutorials use, so every student should do it first. No tutorial relies on setup done in another.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials extension for VS Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with `learnr2::run_tutorial()`, providing the short name of the tutorial and the package name.

```
learnr2::run_tutorial(name = "exploratory-data-analysis",
                     package = "think.stats")
```

The tutorials are being written, one per chapter, in the book's order. Each is listed here when it is added.

- *Exploratory Data Analysis* ("exploratory-data-analysis"). Chapter 1: reading the National Survey of Family Growth pregnancy file and checking it against the codebook, until a bar chart stretched to 100 pounds exposes the special codes 97 to 99 (and one 51-pound baby) hiding in the birth weights; then converting ages from centiyears, combining pounds and ounces, and summarizing 9,038 birth weights with the mean, variance, and standard deviation. <!-- 1 -->
- *Distributions* ("distributions"). Chapter 2: frequency tables and bar charts of the NSFG's live births, building to the discovery that respondents round birth weights to whole pounds and that 39 weeks is by far the most common pregnancy length, with outliers on both sides; then comparing first babies with others, who turn out to arrive only 13 hours later on average, a Cohen's effect size of 0.029. <!-- 2 -->
- *Probability Mass Functions* ("probability-mass-functions"). Chapter 3: turning counts into probabilities and summarizing a PMF with its mean, variance, and mode. One topic finds the class size paradox: the average class has 24 students, but students see an average of 29. The other compares the PMFs of pregnancy length for first babies and others, who turn out to be less likely to arrive in week 39 and more likely in weeks 41 and 42. <!-- 3 -->
- *Cumulative Distribution Functions* ("cumulative-distributions"). Chapter 4: percentile ranks, percentiles, and the CDF and its inverse, using the James Joyce Ramble 10K results, in which the book's author ran faster than 94% of the field; then robust statistics and CDF comparison on the NSFG births, where uncleaned special codes distort the mean, the standard deviation, and above all skewness, but not the median, the IQR, or quartile skewness, and CDFs show first babies slightly lighter throughout the distribution. <!-- 4 -->
- *Modeling Distributions* ("modeling-distributions"). Chapter 5: comparing data with theoretical distributions in tables and CDF plots. Skeet hits are binomial and NHL goals Poisson and exponential, though a per-minute histogram shows goals are not equally likely in every second; then simulated pumpkins, NSFG birth weights (normal, which misses the lightest babies), and BRFSS adult weights, which turn out to be lognormal. <!-- 5 -->
- *Probability Density Functions* ("probability-density-functions"). Chapter 6: probability densities, kernel density estimation, and the conversions between PMFs, CDFs, and PDFs. The first topic finds probabilities as areas under a normal model of NSFG birth weights and discovers that 61% of babies weigh 6 to 8 pounds where the model expects 57%; the second builds a kernel density estimate by hand, then shows that the intervals between 44 births in one Brisbane hospital follow an exponential model. <!-- 6 -->
- *Relationships Between Variables* ("relationships"). Chapter 7: scatter plots, decile plots, and correlation, using the NLSY97. The first topic cleans the survey's missing-data codes and builds a scatter plot and then a decile plot of SAT math against SAT verbal scores, which go together almost linearly; the second builds correlation from standard scores, finds the income cap and the zero incomes, and shows that rank correlation (0.38) beats Pearson correlation (0.30) for 9th-grade math scores against family income at 40. <!-- 7 -->
- *Estimation* ("estimation"). Chapter 8: simulating penguin weights to test whether the sample mean and median are consistent, unbiased, accurate and robust, finding that weights recorded in pounds drag many sample means far from the truth but barely move the medians; then resampling the weights of 68 chinstrap penguins for a standard error and a 90% confidence interval for their mean weight, 3.66 to 3.81 kg. <!-- 8 -->
- *Hypothesis Testing* ("hypothesis-testing"). Chapter 9: test statistics, null hypotheses and p-values by simulation. The first topic spins a coin and shuffles first babies and others, finding a p-value of 16% for their 0.078-week difference in pregnancy length; the second tests standard deviations, a correlation and a possibly crooked die, finding that the die's p-value is 0.13 with one test statistic and 0.04 with the chi-squared statistic. <!-- 9 -->
- *Least Squares* ("least-squares"). Chapter 10: fitting a straight line by least squares, measuring its errors with residuals, mean squared error and R², and showing its uncertainty by bootstrapping. The first topic fits body mass to flipper length for 151 Adélie penguins, finds the line explains only 22% of the variation, and shows 101 bootstrap fits fanning out at the extremes; the second fits weight to height for 395,832 BRFSS adults and finds that a line fit to log weight follows the skewed data better and curves upward on the original scale. <!-- 10 -->
- *Multiple Regression* ("multiple-regression"). Chapter 11: fitting linear models with several explanatory variables to Adélie penguin measurements, finding that correlated predictors add less R² than their sum, then logistic regression to predict a penguin's sex from its body mass and culmen length; with the NSFG, using mother's age as a control variable shrinks the gap between first babies and others from 0.125 to 0.05 pounds, no longer statistically significant. <!-- 11 -->
- *Time Series Analysis* ("time-series-analysis"). Chapter 12: reshaping monthly US electricity data from the EIA and decomposing nuclear generation into trend, seasonal and residual parts, then forecasting it with a linear trend that ran 3.8% too high after 2020; then modeling the year-over-year differences with autoregression and a moving average, and fitting the same seasonal ARIMA model with `arima()`, whose forecast misses by 3.4% with every month inside its 95% interval. <!-- 12 -->
- *Survival Analysis* ("survival-analysis"). Chapter 13: survival, hazard and cumulative hazard functions for 50 light bulbs, finding that the hazard is highest between 1,500 and 2,000 hours; then a weighted bootstrap and Kaplan-Meier estimation of women's age at first marriage in ten NSFG cycles, where handling censoring cuts the estimated share of 1960s-born women who never marry from about 35% to 10%, and 101 resamples show each generation since the 1940s marrying later than the one before. <!-- 13 -->
- *Analytic Methods* ("analytic-methods"). Chapter 14: normal probability plots and the algebra of normal distributions, used to compute the sampling distribution of the difference in mean weight between male and female Adélie penguins, whose 90% confidence interval (590 to 759 g) matches simulation; then the Central Limit Theorem, where it works and where it fails, used to test first babies' pregnancy lengths with a normal model whose p-value, 0.168, matches resampling and the t test. <!-- 14 -->
