# tidyslicer (development version)

## Fixes that prevent a wrong number

* `read_slicer()` stops at a total that has no date beside it, when some of the other dates
  have no total. Before, a total for all years or quarters got the dates of the last one.
* `read_slicer()` no longer fills in a blank quarter when another slice is between the year
  and the quarter.
* `read_slicer()` and `compare_exports()` stop if some files hold percentages and others hold
  plain numbers for the same measure.
* `read_slicer()` warns if files that are read together have different filters. Files that you
  give different names are not compared.
* `read_slicer()` warns if a percentage may have been stored as a number that is 100 times
  too small.
* `read_slicer()` says which years and quarters go past the Session Date Range, because
  they may hold only part of the year or quarter. It also says if a total includes rows
  that are not in the export.
* Averages, medians and other summaries are no longer mistaken for counts. Slicer Dicer can store
  them as whole numbers, so `add_rate()` and `slicer_masking()` treated them as numbers of
  patients. Now `measure` keeps the word from the export's title, such as "Median Patient Age in
  Years".
* `add_population()` stops unless the census table lists each age group exactly once for each
  place, so nobody is counted twice. It also works with dates that became text in a CSV file.
* Bar charts and heatmaps keep a period whose categories were all left out by
  `max_categories`.
* "Total" and "None of the above" are recognized when they contain a non-breaking space.
  Before, they were read as categories.

## New features

* The guide is now a tutorial, "Get started with tidyslicer". It goes from a folder of exports
  to a chart, and shows how to avoid common mistakes, such as adding up totals.
* The guide shows how to set up Row Slices and Column Slices in Slicer Dicer, so that every
  export can be read.
* `read_slicer()` gives better advice when an export has two slices in Row Slices, or has its
  dates set to All Time. Before, it said to export the file again, which gave the same file.
* The help pages say what an export leaves out: whether patients had to meet all or any of the
  choices in one filter, why a percentage is blank, and up to which date the data is complete.
* The guides to maps and census data say that county is less reliable than ZIP code in Cosmos.
* You can name the files you read together, such as
  `read_slicer(c(women = "women.xlsx", men = "men.xlsx"))`. The table gets a `group`
  column that holds the names. This lets you combine exports that have the same slices and
  dates but different filters.
* New `add_rate()` divides the counts in one export by the counts in another, and adds a
  95% confidence interval. A masked count gets no rate. Instead you get the lowest and
  highest the rate could be.
* `plot_slicer()` can show a rate, a share or any other column of numbers in every type of
  chart, such as `plot_slicer(rates, type = "map", show = "rate")`. Masked cells are marked,
  and never get a number.
* `slicer_masking()` has a new column, `can_work_out`, and a warning. They show which masked
  counts a reader could work out from the total and the other counts. Another warning says
  if some masked cells could not be checked.
* The new guide "What to do about 10 or fewer" shows how to use masked counts in an
  analysis, check a table before you share it, and describe them in your methods.
* You can save more than one password, as `SLICER_PASSWORD`, `SLICER_PASSWORD_2` and so
  on. `read_slicer()` tries each one, so a folder can hold files with different passwords.
* New `compare_exports()` shows which cells changed between two exports of the same data,
  because numbers in Cosmos for past dates can change later.
* `read_slicer()` can read tables that have quarters down the side with a slice, such as
  counties, beside them.
* Clearer messages when a function gets a file name instead of a table, and when
  `split_county()` cannot find the county column.
* `plot_slicer(type = "map")` draws a map of counties or states. Masked areas are gray,
  and names that are not on the map are listed. It needs the usmapdata package. The new
  guide "What the maps look like" has examples.
* `plot_slicer()` has two new options: `colors` changes the colors, and `breaks` puts the
  values on a map or heatmap into color groups, such as under 80% and 80% or more.
* New `add_fips()` adds the Census number of each county or state, which helps you join
  an export to other data. Names are never guessed.
* New `add_population()` adds the census population of each county or state, for the year,
  ages and census source you choose. It needs the tidycensus package.
* The new guide "Compare counts with the census population" shows how to work out the share
  of a county's residents who are in Cosmos.
* New `plot_slicer()` makes a line chart, bar chart or heatmap from the table in one
  line. Masked cells are marked "10 or fewer" and are never drawn as a number. It needs
  the ggplot2 package.

# tidyslicer 0.2.1

* `read_slicer()` recognizes a total that has a note beside it, "Total: Total includes all
  data, including data from rows not currently displayed." Before, it was read as a category,
  so adding up the categories gave a number that was too large.
* `?read_slicer` says that a total for all years may get the dates of the last year.
* The README links to the guide and says how to report a problem safely.
* The examples in the help pages can all be run.

# tidyslicer 0.2.0

## Clearer messages

* Messages say which row, cell or slice has the problem, and give one fix that
  matches it.
* A damaged file is no longer reported as a wrong password.
* Long messages are shortened so that R does not cut off the advice at the end.

## Fixes

* `slicer_masking()` works with plain data frames, such as the result of `merge()`.
* `slicer_masking()` stops if `by` names one of the summary's own columns.
* `split_county()` returns text columns for a table with no rows.
* Folders whose names end in `.xlsx` are no longer read as files.

## Help pages

* The steps for saving a password say where to type and how to restart R.
* `?read_slicer` lists the layouts that do not work, and says that Excel error cells
  are read as blanks.

# tidyslicer 0.1.0

* First version, with `read_slicer()`, `slicer_info()`, `slicer_masking()`,
  `slicer_password()` and `split_county()`.
