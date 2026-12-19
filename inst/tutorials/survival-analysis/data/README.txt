survival-analysis tutorial data

lamps.csv       The lifespans of 50 new light bulbs that researchers installed,
                left on continuously, and checked every 12 hours until all 50
                had expired. From Table 2 of V. J. Menon and D. C. Agrawal,
                "Renewal Rate of Filament Lamps: Theory and Experiment,"
                Journal of Failure Analysis and Prevention 7 (2007), p. 421,
                https://doi.org/10.1007/s11668-007-9074-9. The book reads the
                copy of that table in a gist by GitHub user epogrebnyak,
                https://gist.github.com/epogrebnyak/7933e16c0ad215742c4c104be4fbdeb1;
                this file is that copy, unchanged, one row for each interval
                in which a bulb expired, plus a first row for hour 0:

  i     row number, 0 to 32
  h     hours since the bulbs were switched on, the end of a 12-hour interval
  f     number of bulbs that expired in the interval ending at h
  K     number of bulbs still burning after h

nsfg_marriage.csv.gz
                Six variables for all 75,769 female respondents to ten cycles
                of the National Survey of Family Growth (NSFG), from 1982
                (cycle 3) to 2022-2023 (cycle 12), from the US Centers for
                Disease Control and Prevention. Read from the book's excerpt
                of the respondent files, data/marriage_nsfg_female.csv.gz in
                AllenDowney/ThinkStats (branch v3), which the book's author
                made with https://github.com/AllenDowney/MarriageNSFG. The
                book's file has nine columns. This one keeps the six that the
                chapter's text uses, with their values unchanged, and leaves
                out the three used only by an end-of-chapter exercise
                (cmdivorcx, fmarno, rmarital):

  cycle      NSFG cycle, 3 to 12
  finalwgt   sampling weight: the number of people in the population the
             respondent represents. The weights of cycles 3 and 4 are on a
             different scale from the others (cycle 4's add up to 5.79
             billion), which is harmless when each cycle is resampled on
             its own.
  cmbirth    date of birth, in century-months (months since December 1899,
             so 1 is January 1900)
  cmintvw    date of interview, in century-months
  cmmarrhx   date of first marriage, in century-months; blank if the
             respondent had not married, and for 124 who had (5 who had
             not married have a date anyway)
  evrmarry   TRUE if the respondent had married before the interview

From the 2015-2017 cycle on, the NSFG reports some of these dates only to the
nearest year, so they are approximate for the three most recent cycles.

Gzipped, since the CSV is 2.6 MB. read_csv() reads it as is.

Built with this R code (readr 2.2.0):

library(tidyverse)

download.file("https://github.com/AllenDowney/ThinkStats/raw/v3/data/marriage_nsfg_female.csv.gz",
              "marriage_nsfg_female.csv.gz", mode = "wb")

read_csv("marriage_nsfg_female.csv.gz", show_col_types = FALSE) |>
  select(cycle, finalwgt, cmbirth, cmintvw, cmmarrhx, evrmarry) |>
  write_csv("nsfg_marriage.csv.gz", na = "")

download.file("https://gist.github.com/epogrebnyak/7933e16c0ad215742c4c104be4fbdeb1/raw/c932bc5b6aa6317770c4cbf43eb591511fec08f9/lamps.csv",
              "lamps.csv")
