cumulative-distributions tutorial data

james_joyce_ramble.csv
                Results for all 1,633 runners who finished the 2010 James
                Joyce Ramble, a 10 kilometer road race in Massachusetts, as
                posted by Cool Running (coolrunning.com). Read from the copy
                of the results page in the book's repo, AllenDowney/ThinkStats
                (branch v3): data/Apr25_27thAn_set1.shtml.

Like the book's nb/relay.py, the code below keeps only the first 44 characters
of each line of the page, so the file has no names, ages, sexes, bib numbers,
or hometowns, and keeps the lines that hold a runner's result. Its columns:

  place     place in the whole field
  div_tot   place in the division, out of the division's runners ("26/256");
            blank for the 37 runners with no division
  division  division, by gender and age range (M4049 = men aged 40 to 49);
            blank for the same 37 runners
  nettime   net time, from crossing the start line to the finish, as text
            ("42:44", or "1:50:09" over an hour). Eight times carry an
            asterisk, as on the page ("34:25*").
  mph       average speed in miles per hour, computed from the page's pace
            column (minutes:seconds per mile) as relay.py does: 3600 divided
            by the pace in seconds

The page's gun time and pace columns are left out: readr reads times like
"30:43" as hours and minutes, which would make them wrong, and mph carries
the pace.

Built with this R code (readr 2.2.0, stringr 1.6.0, purrr 1.2.2):

library(tidyverse)

url <- "https://github.com/AllenDowney/ThinkStats/raw/v3/data/Apr25_27thAn_set1.shtml"
download.file(url, "Apr25_27thAn_set1.shtml")

read_lines("Apr25_27thAn_set1.shtml") |>
  str_sub(1, 44) |>
  str_trim() |>
  str_split("\\s+") |>
  keep(\(t) length(t) %in% c(4, 6) && all(str_detect(tail(t, 3), ":"))) |>
  map(\(t) if (length(t) == 4) c(t[1], NA, NA, t[2:4]) else t) |>
  map(\(t) set_names(t, c("place", "div_tot", "division", "guntime",
                          "nettime", "pace"))) |>
  bind_rows() |>
  mutate(place = as.integer(place),
         mph = 3600 / (as.integer(str_extract(pace, "^\\d+")) * 60 +
                         as.integer(str_extract(pace, "\\d+$")))) |>
  select(place, div_tot, division, nettime, mph) |>
  write_csv("james_joyce_ramble.csv", na = "")

nsfg_preg.csv   An exact copy of exploratory-data-analysis/data/nsfg_preg.csv:
                13 variables for all 13,593 pregnancies in the pregnancy file
                of the National Survey of Family Growth (NSFG), Cycle 6
                (January 2002 to March 2003), with the raw codes uncleaned.
                See exploratory-data-analysis/data/README.txt for its
                variables and the R code that built it.
