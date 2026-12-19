probability-density-functions tutorial data

babyboom.csv    The time of birth, sex, and birth weight of each of the 44
                babies born at the Mater Mothers' Hospital in Brisbane,
                Australia, on December 18, 1997, as reported in The Sunday
                Mail (Brisbane) on December 21, 1997, and published by Peter
                K. Dunn in the Journal of Statistics Education's "Datasets
                and Stories" (Dunn 1999, volume 7, number 3,
                https://jse.amstat.org/v7n3/datasets.dunn.cfm). Read from the
                copy of the raw file in the book's repo, AllenDowney/ThinkStats
                (branch v3): data/babyboom.dat, which is the JSE's
                https://jse.amstat.org/datasets/babyboom.txt. The values are
                exactly as in the file, in its order, with no missing values:

  time         time of birth on the 24-hour clock (5 = 00:05, 2355 = 23:55)
  sex          sex of the child (1 = girl, 2 = boy)
  weight_g     birth weight in grams
  minutes      number of minutes after midnight of each birth

Built with this R code (readr 2.2.0):

library(tidyverse)

download.file("https://github.com/AllenDowney/ThinkStats/raw/v3/data/babyboom.dat",
              "babyboom.dat")

# The data start after 59 lines of description, in four columns of 8
# characters each.
read_fwf("babyboom.dat",
         fwf_widths(c(8, 8, 8, 8), c("time", "sex", "weight_g", "minutes")),
         skip = 59, col_types = cols(.default = col_integer())) |>
  write_csv("babyboom.csv")
