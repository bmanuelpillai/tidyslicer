# tidyslicer 0.2.1

* `read_slicer()` recognizes a total that has a note beside it, "Total: Total includes all
  data, including data from rows not currently displayed." Before, it was read as a category,
  so adding up the categories gave a number that was too large.
* "Total" and "None of the above" are recognized when they contain a non-breaking space.
  Before, they were read as categories, so adding up the categories counted people twice.
* `read_slicer()` stops at a total that is worded in a way it does not know, such as "TOTAL".
  Before, it was read as a category, so adding up the categories counted people twice.
* `read_slicer()` stops at a blank year where a label before it, such as a county, changes.
  Before, the row got the last year of the county above it.
* Rows that appear in two files are found even if the measure has a non-breaking space in one
  of them. Before, adding up the categories counted people twice. Line breaks and extra spaces
  in the details at the top of a file are now read as one space.
* A file with more than one measure gets a message that says to export one measure at a time.
* A folder that R is not allowed to open is no longer reported as having no `.xlsx` files. The
  message says how to give RStudio permission on a Mac. A file that R cannot open gets the
  same advice.
* `?read_slicer` says that a total for all years may get the dates of the last year. It also
  says what to check in filters, percentages, averages and medians.
* The README says that adding up categories can give a number that is too low, and that R may
  show fewer decimals than Excel.
* The README links to the guide and says how to report a problem safely.
* The examples in the help pages can all be run.
* `?tidyslicer` opens a help page about the package.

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
