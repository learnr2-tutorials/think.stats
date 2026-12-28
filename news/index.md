# Changelog

## think.stats (development version)

- Every tutorial now has voice questions, three in most. Exercises after
  each one are renumbered, so answers saved in a browser under the old
  numbers no longer line up.

- Prompts state the goal in plain words, without function names, column
  names, or rounding instructions. Knowledge drops are at most two
  sentences.

- Added the tutorial for Chapter 13, *Survival Analysis*
  (`survival- analysis`), with the book’s light-bulb lifespans
  (`lamps.csv`) and a six- column extract of its NSFG marriage file
  (`nsfg_marriage.csv.gz`). Adds **survival** to Suggests.

- Added the tutorial for Chapter 14, *Analytic Methods*
  (`analytic-methods`), which shares the penguins and NSFG extracts.

- Added the tutorial for Chapter 12, *Time Series Analysis*
  (`time-series- analysis`), with the EIA’s monthly net-generation file
  as its data.

- Added the tutorial for Chapter 10, *Least Squares* (`least-squares`),
  which shares the penguins and BRFSS extracts.

- Added the tutorial for Chapter 11, *Multiple Regression*
  (`multiple- regression`), with the Palmer penguins and the NSFG birth
  weights. The package now requires R 4.2, for the `_` placeholder in
  pipes.

- A data file that several tutorials use now ships once, in the first
  tutorial that uses it. Later tutorials download it from there and copy
  it in at render, so the NSFG pregnancy extract is no longer repeated
  in six tutorials.

- Added the tutorial for Chapter 9, *Hypothesis Testing*
  (`hypothesis- testing`).

- Added the tutorial for Chapter 8, *Estimation* (`estimation`), with
  the raw Palmer penguins data (`penguins_raw.csv`).

- Added the tutorial for Chapter 6, *Probability Density Functions*
  (`probability-density-functions`), with an extract of the Brisbane
  baby boom data.

- Added the tutorial for Chapter 7, *Relationships Between Variables*
  (`relationships`), with an extract of the NLSY97.

- Added the tutorial for Chapter 5, *Modeling Distributions*
  (`modeling- distributions`), with data files of Olympic skeet scores,
  NHL goal times, and the 2008 BRFSS (`brfss.csv.gz`, which later
  tutorials reuse).

- Added the tutorial for Chapter 4, *Cumulative Distribution Functions*
  (`cumulative-distributions`), with a data file of the James Joyce
  Ramble 10K results.

- Added the tutorial for Chapter 3, *Probability Mass Functions*
  (`probability-mass-functions`).

- Added the tutorial for Chapter 2, *Distributions* (`distributions`).

- Added the tutorial for Chapter 1, *Exploratory Data Analysis*
  (`exploratory- data-analysis`), the package’s reference tutorial, with
  `nsfg_preg.csv`, the extract of the National Survey of Family Growth
  pregnancy file that later tutorials reuse.

- First version: the package, its tests, and its project guide, with one
  tutorial planned for each chapter of *Think Stats: Exploratory Data
  Analysis in Python*.
