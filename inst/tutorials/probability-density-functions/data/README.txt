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

nsfg_preg.csv   A copy of the file of the same name in the
                exploratory-data-analysis tutorial's data/, unchanged. Its
                description and the code that built it follow.

nsfg_preg.csv   13 variables for all 13,593 pregnancies in the pregnancy file of
                the National Survey of Family Growth (NSFG), Cycle 6
                (January 2002 to March 2003), from the US Centers for Disease
                Control and Prevention. Read from the copy of the raw data in
                the book's repo, AllenDowney/ThinkStats (branch v3):
                data/2002FemPreg.dat.gz, a fixed-width file, and
                data/2002FemPreg.dct, its Stata dictionary.

The values are the raw codes, exactly as in the file, including the special
codes the chapter teaches students to clean: 97, 98, and 99 (and one value of
51) in birthwgt_lb, 97, 98, and 99 in birthwgt_oz, and agepreg in centiyears.
A blank cell is a blank field in the raw file. The variables are the ones the
book uses from this file in Chapters 1 to 14, so later tutorials can copy this
same file into their own data/:

  caseid       respondent ID
  pregordr     pregnancy order (1 = the respondent's first pregnancy)
  outcome      pregnancy outcome (1 = live birth, 2 = induced abortion,
               3 = stillbirth, 4 = miscarriage, 5 = ectopic pregnancy,
               6 = current pregnancy)
  prglngth     duration of the pregnancy in weeks (a recode)
  birthord     birth order (1 = first live birth); blank if not a live birth
  birthwgt_lb  birth weight, pounds part (97, 98, 99 = not ascertained,
               refused, don't know)
  birthwgt_oz  birth weight, ounces part (97, 98, 99 as above)
  agepreg      mother's age at the end of the pregnancy, in centiyears
  babysex      sex of the first liveborn baby (1 = male, 2 = female,
               7 = not ascertained, 9 = don't know)
  nbrnaliv     number of babies born alive (9 = don't know)
  hpagelb      father's age at the time of the birth (97, 98, 99 as above)
  fmarital     formal marital status (1 = married, 2 = widowed,
               3 = divorced, 4 = separated, 5 = never married)
  finalwgt     final post-stratified and adjusted sampling weight

Built with this R code (readr 2.2.0):

library(tidyverse)

url <- "https://github.com/AllenDowney/ThinkStats/raw/v3/data/"
download.file(paste0(url, "2002FemPreg.dct"), "2002FemPreg.dct")
download.file(paste0(url, "2002FemPreg.dat.gz"), "2002FemPreg.dat.gz")

vars <- c("caseid", "pregordr", "outcome", "prglngth", "birthord",
          "birthwgt_lb", "birthwgt_oz", "agepreg", "babysex", "nbrnaliv",
          "hpagelb", "fmarital", "finalwgt")

# Each dictionary line gives a variable's starting column, name, and width,
# as in: _column(275)  byte  prglngth  %2f  "DURATION OF ..."
spec <- read_lines("2002FemPreg.dct") |>
  str_match("_column\\((\\d+)\\)\\s+\\S+\\s+(\\w+)\\s+%(\\d+)") |>
  as_tibble(.name_repair = ~ c("line", "start", "name", "width")) |>
  drop_na() |>
  mutate(across(c(start, width), as.integer),
         end = start + width - 1) |>
  filter(name %in% vars) |>
  arrange(match(name, vars))

read_fwf("2002FemPreg.dat.gz",
         fwf_positions(spec$start, spec$end, spec$name),
         col_types = cols(.default = col_double())) |>
  write_csv("nsfg_preg.csv", na = "")
