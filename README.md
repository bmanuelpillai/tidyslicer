# tidyslicer

tidyslicer is an R package for people who use Slicer Dicer in
[Epic Cosmos](https://cosmos.epic.com/). It reads the password-protected Excel
files you export and puts them in one tidy table, with one row for each cell.

The [tidyslicer website](https://bmanuelpillai.github.io/tidyslicer/) has a guide and a
page for each function.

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

Once tidyslicer is on CRAN, R's official collection of packages, type this in the R console and
press Enter:

```r
install.packages("tidyslicer")
```

If R says that the package is not available, install it from GitHub instead. Type these two
lines, pressing Enter after each one. The first installs pak, a package that installs other
packages.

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
| `slicer_masking()` | Counts masked and blank cells |
| `split_county()` | Splits `"FULTON, GA"` into a county and a state |
| `slicer_password()` | Finds your saved password, without showing it |

For a longer example that starts with a folder of exports and ends with a count of
the masked cells, see [the guide](https://bmanuelpillai.github.io/tidyslicer/articles/tidyslicer.html).

## What to know before you use it

- **Masked counts:** `10 or fewer` becomes a missing `value` with `masked = TRUE`.
  The true count is anywhere from 0 to 10.
- **Blank cells:** these are missing too, but `masked` is `FALSE`. Exports do not
  say why a cell is blank. Excel error cells, such as `#N/A`, are read as blank too.
- **Totals:** rows for "Total" and "None of the above" are kept. Use `row_type` to
  leave them out before you add anything up.
- **Adding up categories:** the answer can be too low, because masked and blank cells have no
  number to add. For an overall number, use the export's own "Total" row.
- **Repeated rows:** if the same measure, slices and period appear twice, in one file
  or in two, `read_slicer()` stops and says where.
- **File names:** files read together must have different names, even if they are in
  different folders.
- **Filters:** files are combined without comparing their filters. Check them with
  `slicer_info()`.
- **Percentages:** Excel can store 93.25% as the number 0.9325, and `value` is then 0.9325.
  Compare one percentage with the same cell in Excel. Files that hold percentages and files
  that hold plain numbers are combined if their measure has the same name.
- **Decimals:** R may show fewer decimals than Excel, such as 40.2 for 40.25%. The full number
  is still there. To see it, type `counts$value`.
- **Averages and medians:** `measure` does not say that a number is an average or a median.
  Look at `session_title` in `slicer_info()`.
- **Unlocked copies:** to open a locked file, the readxl package writes an unlocked
  copy to R's temporary folder and deletes it after reading. If R crashes while
  reading, that copy can be left behind.
- **Saved results:** anything you save from the table, for example with
  `saveRDS()`, has no password.

## Get help or report a problem

[Open an issue](https://github.com/bmanuelpillai/tidyslicer/issues) and paste the full
error message. Anyone can read issues, so never attach an export or include counts,
percentages or your password. Error messages leave those out.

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
