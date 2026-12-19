relationships tutorial data

nlsy97.csv      5 variables for all 8,984 participants in the National
                Longitudinal Survey of Youth 1997 (NLSY97), from the U.S.
                Bureau of Labor Statistics. Read from the book's own excerpt
                of the NLSY97, which its author made with the NLS
                Investigator and redistributes with permission, in the
                book's repo, AllenDowney/ThinkStats (branch v3):
                data/nlsy97-extract.csv.gz. That file has 34 columns. This
                one keeps the 5 that Chapter 7 uses in its text.

The values are the raw codes, exactly as in the excerpt, and the columns keep
the NLSY's reference numbers as their names, as the book does before renaming
them. The tutorial teaches students to clean the special codes: negative
values are the NLSY's codes for missing data (-1 = refused, -2 = don't know,
-3 = invalid skip, -4 = valid skip, -5 = non-interview), and a few SAT scores
are below 200, the lowest possible score.

  R0000100     participant ID (the tutorial renames it id)
  R1318200     score on the math section of the Peabody Individual
               Achievement Test (PIAT), taken in 9th grade (piat_math)
  R9793800     SAT verbal score (sat_verbal)
  R9793900     SAT math score (sat_math)
  U4949700     gross family income in 2021, in U.S. dollars, capped at
               599,728 (income)

Built with this R code (readr 2.2.0):

library(tidyverse)

url <- "https://github.com/AllenDowney/ThinkStats/raw/v3/data/"
download.file(paste0(url, "nlsy97-extract.csv.gz"), "nlsy97-extract.csv.gz")

read_csv("nlsy97-extract.csv.gz",
         col_select = c(R0000100, R1318200, R9793800, R9793900, U4949700),
         show_col_types = FALSE) |>
  write_csv("nlsy97.csv")
