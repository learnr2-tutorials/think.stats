modeling-distributions tutorial data

All four files are built from copies of the raw data in the book's repo,
AllenDowney/ThinkStats (branch v3), data/ directory. The build code is at the
end of this file.

skeet.csv       The qualification results of the men's skeet competition at
                the 2020 Summer Olympics: one row for each of the 30
                competitors, with the number of hits (out of 25) in each of
                the five rounds. From the table on the Wikipedia page
                "Shooting at the 2020 Summer Olympics - Men's skeet", which
                the book's author downloaded on July 15, 2024 (the book's
                file Shooting_at_the_2020_Summer_Olympics_Mens_skeet, an HTML
                page). The columns are the page's, renamed:

                  rank, athlete, country
                  round_1 to round_5   hits in each round
                  total                the page's total, without its
                                       countback notes ("121 CB:37" is 121)

                The values are as published, including one error the
                tutorial has students find: Azmy Mehelba's rounds add up to
                114, but his total, which matches his rank, is 120.

nhl_goals.csv   The time of every goal scored in regulation play (the first
                60 minutes, not overtime or shootouts) in the 1,312 games of
                the 2023-2024 National Hockey League regular season: 7,899
                rows, one for each goal. The book's author scraped them from
                Hockey Reference (https://www.hockey-reference.com/leagues/NHL_2024_games.html)
                on July 16, 2024 and saved them in nhl_2023_2024.hdf, an HDF5
                file with one key per game. Every game had at least one goal,
                so every game appears.

                  game   the key: the date of the game, a 0, and the home
                         team's three-letter abbreviation (202310100PIT)
                  time   seconds since the start of the game, 0 to 3600

nsfg_preg.csv   A copy of exploratory-data-analysis/data/nsfg_preg.csv: 13
                variables for all 13,593 pregnancies in the 2002 pregnancy
                file of the National Survey of Family Growth, with the raw
                codes. See that tutorial's data/README.txt for its source and
                the code that built it.

brfss.csv.gz    Three variables for all 414,509 respondents to the 2008
                Behavioral Risk Factor Surveillance System (BRFSS) survey,
                from the US Centers for Disease Control and Prevention. Read
                from the book's copy of the fixed-width raw file,
                CDBRFS08.ASC.gz, at the column positions the book's
                read_brfss() uses. The values are the raw codes, exactly as
                in the file. The variables are the ones the book uses from
                this file in any chapter (5, 6, 7, 8, and 10), so later
                tutorials can copy this same file into their own data/:

                  sex     1 = male, 2 = female
                  htm3    height in centimeters (999 = missing)
                  wtkg2   weight in kilograms, times 100: 7727 is 77.27 kg
                          (99999 = missing)

                Gzipped, since the CSV is 4.6 MB. read_csv() reads it as is.

Built with this R code (readr 2.2.0, rvest 1.0.5, hdf5r 1.3.16):

library(tidyverse)
library(rvest)
library(hdf5r)

url <- "https://github.com/AllenDowney/ThinkStats/raw/v3/data/"
skeet_file <- "Shooting_at_the_2020_Summer_Olympics_Mens_skeet"
download.file(paste0(url, skeet_file), skeet_file)
download.file(paste0(url, "nhl_2023_2024.hdf"), "nhl_2023_2024.hdf", mode = "wb")
download.file(paste0(url, "CDBRFS08.ASC.gz"), "CDBRFS08.ASC.gz", mode = "wb")

# The seventh table on the page holds the qualification results.
read_html(skeet_file) |>
  html_table() |>
  pluck(7) |>
  transmute(rank = Rank, athlete = Athlete, country = Country,
            round_1 = `1`, round_2 = `2`, round_3 = `3`, round_4 = `4`,
            round_5 = `5`, total = parse_number(`Total[3]`)) |>
  write_csv("skeet.csv")

# Each key is a pandas Series, stored as an HDF5 group whose "values" dataset
# holds the goal times.
nhl <- H5File$new("nhl_2023_2024.hdf", mode = "r")
map(names(nhl), \(key) tibble(game = key, time = nhl[[key]][["values"]]$read())) |>
  list_rbind() |>
  write_csv("nhl_goals.csv")
nhl$close_all()

file.copy("../../exploratory-data-analysis/data/nsfg_preg.csv", "nsfg_preg.csv")

read_fwf("CDBRFS08.ASC.gz",
         fwf_cols(sex = c(143, 143), htm3 = c(1251, 1253), wtkg2 = c(1254, 1258)),
         col_types = cols(.default = col_double())) |>
  write_csv("brfss.csv.gz", na = "")
