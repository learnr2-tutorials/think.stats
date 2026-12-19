hypothesis-testing tutorial data

dice.csv        The chapter's 60 rolls of a die that a casino suspects is
                crooked (Think Stats, 3rd edition, Chapter 9, "Testing
                Proportions"), with the book's exact frequencies. The die
                and the rolls are the book's own example:

  outcome      the face of the die, 1 to 6
  freq         the number of the 60 rolls that showed that face

Built with this R code (readr 2.2.0):

library(tidyverse)

tibble(outcome = 1:6, freq = c(8, 9, 19, 5, 8, 11)) |>
  write_csv("dice.csv")
