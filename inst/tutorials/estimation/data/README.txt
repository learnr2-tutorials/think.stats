estimation tutorial data

penguins_raw.csv
                The raw Palmer penguins data: all 344 penguins (152 Adelie,
                124 Gentoo, 68 Chinstrap) that researchers at Palmer Station,
                Antarctica, studied in the 2007-08 to 2009-10 nesting seasons,
                with all 17 columns. An unchanged copy of the file the book
                downloads, at the same commit, from Allison Horst's
                palmerpenguins repo:

                https://raw.githubusercontent.com/allisonhorst/palmerpenguins/c19a904462482430170bfe2c718775ddb7dbb885/inst/extdata/penguins_raw.csv

                Two penguins have no body mass (comment: "Adult not
                sampled."), which is why the book counts 342 penguins. The
                column names are the originals, with spaces and units, such
                as Body Mass (g), Culmen Length (mm), and Flipper Length (mm).
                Missing values are the text NA, which read_csv() reads as
                missing. Chapters 9, 10, 11, and 14 of the book use the same
                file. Later tutorials share this copy rather than shipping
                their own.

                Citation: Horst AM, Hill AP, Gorman KB (2020). palmerpenguins:
                Palmer Archipelago (Antarctica) penguin data. R package
                version 0.1.0. https://allisonhorst.github.io/palmerpenguins/.
                doi: 10.5281/zenodo.3960218. The data were collected for
                Gorman KB, Williams TD, Fraser WR (2014), PLoS ONE 9(3):e90081,
                https://doi.org/10.1371/journal.pone.0090081, by the Palmer
                Station Antarctica LTER, and are released under CC0.

                R (4.5.0 and later) ships the same data as
                datasets::penguins_raw.

Built with this R code:

download.file(
  "https://raw.githubusercontent.com/allisonhorst/palmerpenguins/c19a904462482430170bfe2c718775ddb7dbb885/inst/extdata/penguins_raw.csv",
  "penguins_raw.csv"
)
