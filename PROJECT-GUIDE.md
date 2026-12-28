# Project guide: think.stats

`think.stats` is a learnr2 tutorial package with one tutorial per
chapter of *Think Stats* (3rd edition), covering exploratory data
analysis, distributions, estimation, hypothesis testing, regression,
time series, and survival analysis. The book teaches Python. **These
tutorials teach the same ideas in R.**

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

This file is the package’s `PROJECT-GUIDE.md`, which the guide requires
of every collection (§1, *The project guide*). It says only what is
specific to this package: its source, what the guide leaves to the
project, and the departures. `CLAUDE.md` only imports it. Both are
build-ignored. When a lesson learned here applies to every collection,
fix it in making-tutorials, not here.

## The source

**[*Think Stats: Exploratory Data Analysis in
Python*](https://allendowney.github.io/ThinkStats/)** (3rd edition) by
Allen B. Downey. Its source is
[AllenDowney/ThinkStats](https://github.com/AllenDowney/ThinkStats): one
Jupyter notebook per chapter. The notebooks in `soln/`
(`soln/chap01.ipynb`) are the source files, with solutions; `nb/` has
the same notebooks without them. Raw data is in `data/`, and figures
that are not plots of data are in `figs/`. Work from the notebook’s
Markdown cells, so that copied sentences are exact.

**License: [CC BY-NC-SA
4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)** for the text,
as the end of every chapter notebook states. (The book’s front page says
only “a Creative Commons license” for non-commercial use, and the repo’s
`LICENSE` is MIT, which covers the code.) The guide’s *copy and adapt*
rules apply (§7, *The source’s license*), under both SA and NC.
Acknowledge with the guide’s sentence, naming CC BY-NC-SA 4.0.

Each chapter’s tutorial:

| \# | Directory | Chapter | Source file |
|----|----|----|----|
| 1 | `exploratory-data-analysis` | [Exploratory Data Analysis](https://allendowney.github.io/ThinkStats/chap01.html) | `soln/chap01.ipynb` |
| 2 | `distributions` | [Distributions](https://allendowney.github.io/ThinkStats/chap02.html) | `soln/chap02.ipynb` |
| 3 | `probability-mass-functions` | [Probability Mass Functions](https://allendowney.github.io/ThinkStats/chap03.html) | `soln/chap03.ipynb` |
| 4 | `cumulative-distributions` | [Cumulative Distribution Functions](https://allendowney.github.io/ThinkStats/chap04.html) | `soln/chap04.ipynb` |
| 5 | `modeling-distributions` | [Modeling Distributions](https://allendowney.github.io/ThinkStats/chap05.html) | `soln/chap05.ipynb` |
| 6 | `probability-density-functions` | [Probability Density Functions](https://allendowney.github.io/ThinkStats/chap06.html) | `soln/chap06.ipynb` |
| 7 | `relationships` | [Relationships Between Variables](https://allendowney.github.io/ThinkStats/chap07.html) | `soln/chap07.ipynb` |
| 8 | `estimation` | [Estimation](https://allendowney.github.io/ThinkStats/chap08.html) | `soln/chap08.ipynb` |
| 9 | `hypothesis-testing` | [Hypothesis Testing](https://allendowney.github.io/ThinkStats/chap09.html) | `soln/chap09.ipynb` |
| 10 | `least-squares` | [Least Squares](https://allendowney.github.io/ThinkStats/chap10.html) | `soln/chap10.ipynb` |
| 11 | `multiple-regression` | [Multiple Regression](https://allendowney.github.io/ThinkStats/chap11.html) | `soln/chap11.ipynb` |
| 12 | `time-series-analysis` | [Time Series Analysis](https://allendowney.github.io/ThinkStats/chap12.html) | `soln/chap12.ipynb` |
| 13 | `survival-analysis` | [Survival Analysis](https://allendowney.github.io/ThinkStats/chap13.html) | `soln/chap13.ipynb` |
| 14 | `analytic-methods` | [Analytic Methods](https://allendowney.github.io/ThinkStats/chap14.html) | `soln/chap14.ipynb` |

## What this package sets

- **Reference tutorial:** `inst/tutorials/exploratory-data-analysis/`.
  Copy its patterns.

- **The NSFG extract.** `exploratory-data-analysis/data/nsfg_preg.csv`
  holds all 13,593 rows of the 2002 pregnancy file and the 13 variables
  the book uses in any chapter, exactly as coded in the raw file:
  `agepreg` in centiyears, the special codes 97 to 99 and the one
  51-pound baby kept. Its `data/README.txt` holds the R code that builds
  it. A later tutorial that uses the pregnancy data shares this file
  (see *Data*) and has students redo the cleaning, with the same names:
  `preg` for the raw tibble, `preg_clean` for the cleaned one
  (`agepreg / 100`; birth-weight codes 51, 97, 98, and 99 and ounce
  codes 97 to 99 set to `NA` with `if_else(x %in% c(...), NA, x)`;
  `totalwgt_lb = birthwgt_lb + birthwgt_oz / 16`). Never ship a
  pre-cleaned copy.

- **The BRFSS extract.** `modeling-distributions/data/brfss.csv.gz`
  holds all 414,509 respondents to the 2008 Behavioral Risk Factor
  Surveillance System, with the three variables the book uses in any
  chapter (`sex`, `htm3`, `wtkg2`), raw codes kept. Its
  `data/README.txt` has the build code. Later tutorials share it, with
  the same names: `brfss` for the raw tibble, `brfss_clean` for the
  cleaned one (`if_else(wtkg2 == 99999, NA, wtkg2 / 100)`, and the same
  for height’s codes).

- **The NLSY97 extract.** `relationships/data/nlsy97.csv` holds the five
  columns of the book’s `nlsy97-extract.csv.gz` that Chapter 7 uses,
  with the survey’s own column names (`R0000100`, …) and raw codes (-3
  to -5, and SAT scores below 200). Students rename and clean them, as
  the book does. A later tutorial shares the file and repeats that work.
  The book redistributes its excerpt “with their permission”; ours is a
  subset of it.

- **The penguins extract.** `estimation/data/penguins_raw.csv` is the
  book’s own `penguins_raw.csv`, unchanged: 344 rows, the original
  column names (`` `Body Mass (g)` `` and so on) and the text `NA` for
  missing values. Chapters 9, 10, 11 and 14 use it too, and share this
  copy. Students meet backticks for the raw names; a tutorial that fits
  models renames the four measurements first, as the book does: `mass`,
  `flipper_length`, `culmen_length`, `culmen_depth`
  (multiple-regression).

- **Simulation.** Every simulating chunk begins `set.seed(1)` unless the
  prompt gives another seed, and the prompt says so. Repeated samples
  are kept long, one row per draw with a `sample` column, and summarized
  with `.by = sample`, not with list-columns or
  [`replicate()`](https://rdrr.io/r/base/lapply.html). Standard
  deviations use [`sd()`](https://rdrr.io/r/stats/sd.html) (n − 1), so
  results can differ from the book’s `np.std` in the third decimal; say
  so where it shows.

- **Regression tables.**
  `tidy(fit, conf.int = TRUE) |> select(-statistic) |> knitr::kable(digits = c(0, k, k, 3, k, k))`,
  then `glance(fit) |> select(r.squared, nobs)`, where k is one place
  finer than the smallest standard error and the prompt states it.
  `kable()` because a tibble prints three significant digits, which
  breaks the one-rounding rule. Logistic regression writes the response
  in the formula, `glm(Sex == "MALE" ~ ..., family = binomial)`; pseudo
  R² is McFadden’s, `1 - deviance / null.deviance`, which statsmodels
  reports. Predictions come from
  `augment(fit, newdata = _, type.predict = "response")` (R 4.2, as
  DESCRIPTION requires).

- **Comparing data with a model.** Discrete data: a `count()` table with
  a `proportion` column beside the model’s
  [`dbinom()`](https://rdrr.io/r/stats/Binomial.html) or
  [`dpois()`](https://rdrr.io/r/stats/Poisson.html) column, then a bar
  chart with the model as points. Continuous data: `stat_ecdf()` for the
  data and
  `geom_function(fun = pnorm, args = list(...), linetype = "dashed")`
  for the model. The model’s parameters are given in the prompt, rounded
  from the student’s own output.

- **Reading data.**
  `read_csv("data/<file>.csv", show_col_types = FALSE)`, in a data chunk
  of its own. Nothing is cached unless it is slow.

- **Plots.** Every plot uses `theme_minimal()`. A distribution plot
  drops missing values and says how many it kept in its caption, in the
  form
  `"9,038 live births with a known weight\nSource: National Survey of Family Growth, 2002-2003"`.

- **Long counts.** A count with more than 20 rows is printed whole
  (`print(n = Inf)`), and the prompt says so.

- **R, not Python.** Every answer chunk is R. The tutorials follow the
  book’s chapters, order, data, and ideas, and do each analysis the way
  an R user would: the tidyverse for data and plots, base R’s `stats`
  functions ([`ecdf()`](https://rdrr.io/r/stats/ecdf.html),
  [`dnorm()`](https://rdrr.io/r/stats/Normal.html),
  [`lm()`](https://rdrr.io/r/stats/lm.html),
  [`t.test()`](https://rdrr.io/r/stats/t.test.html)) for the statistics,
  and a few established packages, such as **survival**, where the book
  uses a Python library. No answer chunk translates the book’s helper
  functions (`Pmf`, `Cdf`, `thinkstats.py`) line by line. The
  Introduction of the first tutorial says once that the book uses Python
  and the tutorials use R.

- **Book sentences about Python.** Never copy a sentence that names a
  Python function, object, or library (pandas, NumPy, `Pmf`,
  `empiricaldist`). Adapt it to describe what the R code does, or leave
  it out. The book’s sentences about statistics usually need no change.

- **Students arrive** having done the *Whole game* tutorials of
  `wickham.r4ds` (Chapters 1 to 8), or the equivalent, so they know the
  tidyverse and **ggplot2**.

- **Data.** The book reads raw survey files from its repo, such as the
  National Survey of Family Growth’s fixed-width `2002FemPreg.dat.gz`
  with its Stata dictionary. A tutorial does not make students parse
  those. Its author builds a small CSV with the variables the chapter
  uses (under 1 MB, gzipped if that helps), keeps the raw codes the
  chapter teaches students to clean, saves it in `data/`, and records in
  `data/README.txt` the source file and the R code that built it.
  Students download the CSV from the tutorial’s `data/` on GitHub.

- **Shared data.** A file that several tutorials use ships once, in the
  `data/` of the first tutorial that uses it, with its
  `data/README.txt`. A later tutorial ships no copy and does not mention
  the file in its own README. Its download prompt gives the first
  tutorial’s URL, and its setup chunk, which students never see, copies
  the file in at render:

  ``` r

  dir.create("data", showWarnings = FALSE)
  file.copy(system.file("tutorials", "exploratory-data-analysis", "data",
                        "nsfg_preg.csv", package = "think.stats"), "data")
  ```

  Rendering works on a copy of the tutorial’s folder, so the copy never
  reaches the package, and answer chunks still read
  `data/nsfg_preg.csv`, as students do. The tests check that the file
  exists where the
  [`system.file()`](https://rdrr.io/r/base/system.file.html) call says.

- **Random numbers.** Set a seed in every answer chunk that simulates or
  samples, and give the seed in the prompt, so that results can be
  compared.

- **The book’s exercises** are not ours (guide §7, *Not its exercises*).

- **Voice questions:** every tutorial has up to three, fewer where the
  tutorial is already near the 35-exercise limit,
  (`allow_audio = TRUE, allow_text = FALSE, max_seconds = 45`), usually
  one after each topic’s finished plot and one on a recent knowledge
  drop. The Introduction tells students to open the tutorial in Chrome
  or Edge.

## Departures from the guide

None yet. Record any departure here: name the rule, say what this
package does instead, and why. Mark a known gap that is not yet fixed
*not yet done*.
