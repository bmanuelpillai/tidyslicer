# tidyslicer

tidyslicer is an R package for people who use Slicer Dicer in
[Epic Cosmos](https://cosmos.epic.com/). It reads the password-protected Excel
files you export and puts them in one tidy table, with one row for each cell.

The [tidyslicer website](https://bmanuelpillai.github.io/tidyslicer/) has a tutorial
and a page for each function.

```r
counts <- read_slicer("my_exports")
```

It works out which way each table runs, reads the periods as dates, and keeps
masked counts separate from blanks and zeros. If it does not recognize a file's
layout, it stops and names the file instead of returning part of a table.

tidyslicer is an independent project. Epic does not endorse it and is not
affiliated with it.

## Install

tidyslicer needs R 4.2 or later.

In the R console, type these two lines, pressing Enter after each one. The first
installs pak, a package that installs other packages.

```r
install.packages("pak")
pak::pak("bmanuelpillai/tidyslicer")
```

## Save your password

1. In the R console, type `usethis::edit_r_environ()` and press Enter. This opens a
   settings file called `.Renviron`. If R says there is no package called 'usethis',
   type `install.packages("usethis")` first.
2. Add this line, with your own password after the equals sign:
   `SLICER_PASSWORD=your_password`
3. Save the file and restart R. In RStudio, choose Session > Restart R.

If your project folder has its own `.Renviron` file, R reads only that one, so add the
line there too. Do not share or upload a file that holds your password.

If some of your exports have a different password, add another line,
`SLICER_PASSWORD_2=your_password`, and so on. tidyslicer tries each one.

## Example

These exports come with the package. Their counties and counts are made up for the example.

```r
library(tidyslicer)
folder <- system.file("extdata", "yearly", package = "tidyslicer")
counts <- read_slicer(folder, password = "test-only")
counts[c("county_of_residence", "period_start", "value", "value_raw", "masked", "row_type")]
#> # A tibble: 27 × 6
#>   county_of_residence period_start value value_raw   masked row_type
#>   <chr>               <date>       <dbl> <chr>       <lgl>  <chr>
#> 1 MAPLE, GA           2018-01-01     412 412         FALSE  category
#> 2 BIRCH, GA           2018-01-01      35 35          FALSE  category
#> 3 WILLOW, GA          2018-01-01      NA 10 or fewer TRUE   category
#> 4 Total               2018-01-01    1650 1650        FALSE  total
#> 5 None of the above   2018-01-01    1190 1190        FALSE  none_of_above
#> # ℹ 22 more rows
```

## Functions

| Function | What it does |
| --- | --- |
| `read_slicer()` | Reads a file, several files or a folder into one table |
| `slicer_info()` | Shows each export's filters, dates and other details |
| `slicer_masking()` | Counts masked and blank cells, and warns if a masked count can be worked out |
| `plot_slicer()` | Makes a line chart, bar chart, heatmap or map. Needs the ggplot2 package, and usmapdata for maps |
| `add_fips()` | Adds the Census number of each county or state. Needs the usmapdata package |
| `add_population()` | Adds the census population of each county or state. Needs the tidycensus package |
| `add_rate()` | Works out rates from two exports, such as patients with flu and all patients |
| `compare_exports()` | Shows which cells changed between two exports of the same data |
| `split_county()` | Splits `"FULTON, GA"` into a county and a state |
| `slicer_password()` | Finds your saved passwords, without showing them |

If you are new to tidyslicer, start with the tutorial,
[Get started with tidyslicer](https://bmanuelpillai.github.io/tidyslicer/articles/tidyslicer.html).
It goes from a folder of exports to a chart, one step at a time.
To see how to work with masked counts and report them, see
[What to do about 10 or fewer](https://bmanuelpillai.github.io/tidyslicer/articles/masked.html).
To see examples of the maps, see
[What the maps look like](https://bmanuelpillai.github.io/tidyslicer/articles/maps.html).
To work out what share of a county is in Cosmos, see
[Compare counts with the census population](https://bmanuelpillai.github.io/tidyslicer/articles/census.html).

## What to know before you use it

- **Row and Column Slices:** in Slicer Dicer, put Date Range first in Row Slices, and one
  other slice in Column Slices. A second slice can go in Row Slices, after Date Range. Use
  the same setup for every file.
- **Masked counts:** `10 or fewer` becomes a missing `value` with `masked = TRUE`.
  The true count is anywhere from 0 to 10.
- **Blank cells:** these are missing too, but `masked` is `FALSE`. Exports do not
  say why a cell is blank. A blank percentage may be one that Slicer Dicer showed as
  "% Unavailable", so do not read it as 0%. Excel error cells, such as `#N/A`, are read as
  blank too.
- **Totals:** rows for "Total" and "None of the above" are kept. Use `row_type` to
  leave them out before you add anything up.
- **Repeated rows:** if the same measure, slices and period appear twice, in one file
  or in two, `read_slicer()` stops and says where.
- **File names:** files read together must have different names, even if they are in
  different folders.
- **Filters:** `read_slicer()` warns if files read together have different filters. See
  them all with `slicer_info()`. If two exports are meant to differ, name them:
  `read_slicer(c(women = "women.xlsx", men = "men.xlsx"))`.
- **Unlocked copies:** to open a locked file, the readxl package writes an unlocked
  copy to R's temporary folder and deletes it after reading. If R crashes while
  reading, that copy can be left behind.
- **Saved results:** anything you save from the table, for example with
  `saveRDS()`, has no password.

## Get help or report a problem

[Open an issue](https://github.com/bmanuelpillai/tidyslicer/issues) and paste the full
error message. Anyone can read issues, so never attach an export or include counts,
percentages or your password. Error messages leave those out, but they can name your
files, categories, places and filters. Remove anything that should not be public.

## Working on the package

Run `pre-commit install` once after cloning. It stops real exports and typed
passwords from being committed. The test files are made by
`data-raw/make_test_files.py`, and everything in them is invented.

## License

MIT

## AI-assisted code

The code in this package was generated with the help of AI tools. It is tested with
made-up files and has been checked on real exports, but mistakes are possible. Before you
rely on a result, compare a few numbers with the original export in Excel.
