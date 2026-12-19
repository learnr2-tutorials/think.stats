time-series-analysis tutorial data

Net_generation_for_all_sectors.csv
                Monthly net electricity generation in the United States,
                January 2001 to June 2024, for 13 rows of the U.S. Energy
                Information Administration's (EIA) electricity data browser
                (https://www.eia.gov/electricity/data/browser/), in thousand
                megawatthours (gigawatt-hours, GWh). An exact, unchanged
                copy of the book's own file, which its author downloaded
                from the EIA in September 2024, in the book's repo,
                AllenDowney/ThinkStats (branch v3):
                data/Net_generation_for_all_sectors.csv. 17,690 bytes.

The file is as the EIA browser exports it, and the tutorial has students deal
with its layout, as the book does:

  - The first four lines are notes: a title, the browser's URL for the query,
    the download time, and the source. The column names are on line 5.
  - Each row is one series ("description"), with its "units" and "source
    key", and each of the other 282 columns is one month ("Jan 2001" to
    "Jun 2024").
  - Five rows ("Net generation for all sectors", "United States", "United
    States : all fuels (utility-scale)", "United States : other renewables",
    "United States : all solar") are headings in the browser, with no values.
  - "--" marks a month with no value: small-scale solar photovoltaic has
    values only from January 2014.

The tutorial uses the "United States : nuclear" row.

Built with this R code:

url <- "https://github.com/AllenDowney/ThinkStats/raw/v3/data/"
download.file(paste0(url, "Net_generation_for_all_sectors.csv"),
              "Net_generation_for_all_sectors.csv")
