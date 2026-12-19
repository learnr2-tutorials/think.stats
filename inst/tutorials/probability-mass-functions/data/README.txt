probability-mass-functions tutorial data

class_sizes.csv The chapter's table of class sizes at a hypothetical college
                that offers 65 classes in a semester (Think Stats, 3rd
                edition, Chapter 3, "The Class Size Paradox"), with the
                book's exact counts. The book writes each size range as a
                half-open interval, [5, 10) and so on. Here each range is
                given by its smallest and largest whole size:

  min_size     smallest class size in the range
  max_size     largest class size in the range
  count        number of classes with a size in the range

Built with this R code (readr 2.2.0):

library(tidyverse)

tibble(min_size = seq(5, 45, by = 5),
       max_size = min_size + 4,
       count = c(8, 8, 14, 4, 6, 12, 8, 3, 2)) |>
  write_csv("class_sizes.csv")
