#' Read Slicer Dicer exports into one tidy table
#'
#' Reads one export, several, or a folder of them, and returns one row per table
#' cell. If any file cannot be read in full, it stops and returns nothing.
#'
#' @section Layouts:
#' Slices can be on the top or the side. Dates can be years across the top, years
#' or quarters down the side, or absent. A table with no dates gets the export's
#' Session Date Range as its period. One measure and one or two slices are
#' supported. Quarters across the top are not, and nor are months, weeks, days or
#' shorter periods.
#'
#' A heading or label that is only a year, such as `2024`, is read as the whole
#' year, even if the session covers only part of it. To check, see `date_start` and
#' `date_end` in [slicer_info()].
#'
#' If a table has a total for all years with no year beside it, check that row.
#' tidyslicer may give it the dates of the last year.
#'
#' @section Masked and blank cells:
#' Slicer Dicer shows small counts as `10 or fewer`. These have `masked = TRUE`
#' and a missing `value`. The true count is anywhere from 0 to 10. Blank cells also
#' have a missing `value`, but `masked` is `FALSE`: exports do not say why a cell
#' is blank. Excel error cells, such as `#N/A`, are read as blank cells too.
#'
#' @section Numbers to check yourself:
#' tidyslicer does not warn you about these:
#'
#' * **Different filters.** Files can cover different groups of people, such as different
#'   ages, and still go in one table. Compare `filters` in [slicer_info()] first.
#' * **Percentages stored as fractions.** Excel can store 93.25% as the number 0.9325, and
#'   `value` is then 0.9325. Compare one percentage with the same cell in Excel.
#' * **Averages and medians.** Slicer Dicer leaves the word "Average" or "Median" out of the
#'   measure, so `measure` does not have it either. Look at `session_title` in [slicer_info()].
#' * **Percentages and plain numbers in different files.** If their measure has the same name,
#'   both go in one table. A `%` in `value_raw` shows which rows are percentages.
#'
#' @section Unlocked copies:
#' To open a password-protected file, the readxl package writes an unlocked copy
#' to R's temporary folder and deletes it after reading. If R crashes while
#' reading, that copy can be left behind. Anything you save from the result, for
#' example with [saveRDS()], has no password.
#'
#' @param path One file, several files, or a folder. For a folder, every `.xlsx`
#'   file directly inside it is read. Files must have different names, even if they
#'   are in different folders.
#' @param password One or more passwords, each tried on every locked file. By
#'   default, [slicer_password()] is used. Files with no password also work.
#'
#' @return A table with one row for each cell of the export:
#' \describe{
#'   \item{source_file}{File name, without its folder.}
#'   \item{measure}{What was measured.}
#'   \item{one column per slice}{Such as `county_of_residence`.}
#'   \item{period_start, period_end}{First and last date.}
#'   \item{value}{The number. Percentages run from 0 to 100, unless Excel stored them as
#'     fractions.}
#'   \item{value_raw}{The cell as text.}
#'   \item{masked}{`TRUE` if the cell said `10 or fewer`.}
#'   \item{row_type}{`total`, `none_of_above` or `category`. Keep only the `category`
#'     rows before you add values up, or people will be counted more than once.}
#' }
#' @export
#' @examples
#' # Made-up exports that come with the package
#' folder <- system.file("extdata", "yearly", package = "tidyslicer")
#' counts <- read_slicer(folder, password = "test-only")
#' counts
#'
#' # With your password saved, only the folder is needed. See ?slicer_password.
#' # counts <- read_slicer("my_exports")
read_slicer <- function(path, password = NULL) {
  tables <- read_each(path, password, parse_table)
  stop_if_slices_differ(tables)
  stop_if_rows_repeat(tables)
  do.call(rbind, tables)
}

stop_if_slices_differ <- function(tables) {
  files <- vapply(tables, get_source_file, "")
  slices <- vapply(tables, describe_slices, "")
  if (length(unique(slices)) == 1) return(invisible())
  lines <- character()
  for (group in unique(slices)) {
    group_files <- shorten_list(files[slices == group])
    lines <- c(lines, paste0(group, ": ", group_files))
  }
  shown <- keep_what_fits(lines, room = 700)
  n_hidden <- length(lines) - length(shown)
  if (n_hidden) {
    shown <- c(shown, paste("and", n_hidden, "more", ngettext(n_hidden, "group", "groups")))
  }
  abort(
    "tidyslicer_different_slices", "These files have different slices, so they do not fit ",
    "in one table.\nTo fix it, put each group below in its own folder, and read one ",
    "folder at a time.\n", paste(shown, collapse = "\n")
  )
}

# Every batch has its own "Total" and "None of the above", so only categories
# count as repeats.
stop_if_rows_repeat <- function(tables) {
  files <- vapply(tables, get_source_file, "")
  keys <- lapply(tables, list_category_keys)
  all_keys <- unlist(keys)
  repeated <- unique(all_keys[duplicated(all_keys)])
  if (!length(repeated)) return(invisible())
  has_repeat <- vapply(keys, function(file_keys) any(file_keys %in% repeated), NA)
  abort(
    "tidyslicer_repeated_rows", length(repeated),
    ngettext(length(repeated), " row is", " rows are"), " in more than one file, so ",
    ngettext(length(repeated), "it", "they"), " would be counted twice: ", shorten_list(files[has_repeat]),
    "\nRows are the same when their measure, slices and dates all match.\n",
    "To fix it, remove the extra files, or read them one at a time."
  )
}

get_source_file <- function(table) table$source_file[1]

get_slice_names <- function(table) setdiff(names(table), fixed_columns)

describe_slices <- function(table) paste(sort(get_slice_names(table)), collapse = " and ")

list_category_keys <- function(table) make_row_key(table[table$row_type == "category", ])

make_row_key <- function(table) {
  make_key(table[c("measure", sort(get_slice_names(table)), "period_start", "period_end")])
}

# "\r" does not appear in the labels, so it cannot be confused with their text.
make_key <- function(columns) {
  mark_missing <- function(x) replace(as.character(x), is.na(x), "\rNA")
  do.call(paste, c(unname(lapply(columns, mark_missing)), sep = "\r"))
}
