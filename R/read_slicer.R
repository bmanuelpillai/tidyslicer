#' Read Slicer Dicer exports into one tidy table
#'
#' Reads one export, several, or a folder of them, and returns one row per table
#' cell. If any file cannot be read in full, it stops and returns nothing.
#'
#' @section Layouts:
#' In Slicer Dicer, Row Slices go down the side and Column Slices go across the top. The
#' setup that always works is Date Range first in Row Slices, and one other slice in Column
#' Slices. A second slice can go in Row Slices, after Date Range. Choose a Start Date and an
#' End Date, not All Time. The newest data may be incomplete, so end on or before the date
#' that Slicer Dicer says the data is complete. The export does not hold that date.
#'
#' * An export needs one measure and one or two slices, on the top or the side.
#' * Dates can be years across the top, years or quarters down the side, with or without a
#'   slice beside them, or absent. Quarters across the top are not supported, and nor are
#'   months, weeks, days or shorter periods.
#' * A table with no dates gets the export's Session Date Range as its period.
#' * A label that is only a year, such as `2024`, is read as the whole year, even if the
#'   session covers only part of it. A message lists the years and quarters that go past the
#'   Session Date Range.
#' * A total for all years or quarters, with no date beside it, is not supported. tidyslicer
#'   stops if it finds one.
#'
#' @section Files with different filters:
#' If two exports differ only in their filters, such as one for women and one for men, name
#' them. The names go in a column called `group`. You can also name folders. A warning lists
#' filters that differ between files with the same name, or with no names.
#'
#' `read_slicer(c(women = "women.xlsx", men = "men.xlsx"))`
#'
#' @section Masked and blank cells:
#' A count shown as `10 or fewer` can be anything from 0 to 10. It gets `masked = TRUE` and a
#' missing `value`. Blank cells and Excel errors, such as `#N/A`, also have a missing `value`,
#' but `masked` is `FALSE`. A blank percentage may be one that Slicer Dicer showed as
#' "% Unavailable", so do not read it as 0%.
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
#'   default, every password you saved is used. See [slicer_password()].
#'
#' @return A table with one row for each cell of the export:
#' \describe{
#'   \item{source_file}{File name, without its folder.}
#'   \item{measure}{What was measured, with a word such as "Average" or "Median" in front if the
#'     export's title has one.}
#'   \item{group}{The name you gave the file. Only if you gave names.}
#'   \item{one column per slice}{Such as `county_of_residence`.}
#'   \item{period_start, period_end}{First and last date.}
#'   \item{value}{The number. Percentages run from 0 to 100.}
#'   \item{value_raw}{The cell as text.}
#'   \item{masked}{`TRUE` if the cell said `10 or fewer`.}
#'   \item{row_type}{`total`, `none_of_above` or `category`. Keep only the `category`
#'     rows before you add values up, or people will be counted more than once.}
#' }
#' @export
#' @examples
#' # Made-up exports that come with the package
#' folder <- system.file("extdata", "yearly", package = "tidyslicer")
#' read_slicer(folder, password = "test-only")
#'
#' # With your password saved, only the folder is needed. See ?slicer_password.
#' # counts <- read_slicer("my_exports")
read_slicer <- function(path, password = NULL) {
  check_group_names(path)
  exports <- read_each(path, password, read_export)
  tables <- lapply(exports, function(export) export$table)
  if (!is.null(names(path))) tables <- Map(add_group, tables, list_groups(path))
  stop_if_slices_differ(tables)
  stop_if_rows_repeat(tables)
  stop_if_units_differ(tables)
  describe_outside_periods(exports)
  describe_hidden_rows(exports)
  warn_small_percentages(tables)
  warn_different_filters(exports, if (is.null(names(path))) "" else list_groups(path))
  do.call(rbind, tables)
}

read_export <- function(cells, header, source_file) {
  table <- parse_table(cells, header, source_file)
  is_outside <- table$period_start < header$date_start | table$period_end > header$date_end
  list(
    table = table,
    filters = header$filters,
    outside_periods = unique(table[is_outside, c("period_start", "period_end")]),
    has_hidden_rows = any(is_total_note(squish(cells$value)))
  )
}

check_group_names <- function(path) {
  groups <- names(path)
  if (is.null(groups) || !any(is.na(groups) | !nzchar(trimws(groups)))) return(invisible())
  stop(
    "You gave names to your files, but at least one name is missing.\n",
    "To fix it, give every file a name, such as ",
    "read_slicer(c(women = \"women.xlsx\", men = \"men.xlsx\")), or leave out all the names.",
    call. = FALSE
  )
}

list_groups <- function(path) {
  rep(names(path), lengths(lapply(unname(path), list_exports)))
}

# Sits among the slices, so that the same row in two groups does not count as a repeat
add_group <- function(table, group) {
  if ("group" %in% names(table)) {
    abort(
      "tidyslicer_unknown_layout", "This export already has a slice called \"group\", so the ",
      "names you gave your files have nowhere to go: ", get_source_file(table),
      "\nTo fix it, read the files one at a time, without names."
    )
  }
  tibble::add_column(table, group = group, .after = "measure")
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
    "To fix it, remove the extra files, or read them one at a time. If they have different ",
    "filters, give them different names, such as ",
    "read_slicer(c(women = \"women.xlsx\", men = \"men.xlsx\"))."
  )
}

# Within one file, a number beside percentages is allowed, because it is not known whether
# Slicer Dicer can write 0% as the number 0. For the same reason, a 0 does not show the unit.
stop_if_units_differ <- function(tables) {
  files <- vapply(tables, get_source_file, "")
  measures <- vapply(tables, function(table) table$measure[1], "")
  units <- vapply(tables, find_unit, "")
  for (measure in unique(measures)) {
    is_percent <- measures == measure & units %in% "percentages"
    is_number <- measures == measure & units %in% "numbers"
    if (!any(is_percent) || !any(is_number)) next
    abort(
      "tidyslicer_different_units", "These files have the same measure, but some hold ",
      "percentages and others hold plain numbers, so their numbers cannot be used together.",
      "\nPercentages: ", shorten_list(files[is_percent]),
      "\nPlain numbers: ", shorten_list(files[is_number]),
      "\nTo fix it, check the measure in Slicer Dicer, and export the files again the same way."
    )
  }
}

find_unit <- function(table) {
  if (any(has_percent_sign(table))) return("percentages")
  if (any(table$value != 0, na.rm = TRUE)) return("numbers")
  NA_character_
}

has_percent_sign <- function(table) grepl("%", table$value_raw, fixed = TRUE)

describe_outside_periods <- function(exports) {
  is_outside <- vapply(exports, function(export) nrow(export$outside_periods) > 0, NA)
  if (!any(is_outside)) return(invisible())
  periods <- unique(do.call(rbind, lapply(exports, function(export) export$outside_periods)))
  periods <- periods[order(periods$period_start), ]
  message(
    "These periods are partly or fully outside the Session Date Range, so their numbers may ",
    "not cover the whole year or quarter: ",
    shorten_list(describe_period(periods$period_start, periods$period_end)),
    ".\nCheck them before you compare them with other periods. Files: ",
    shorten_list(list_files(exports[is_outside]))
  )
}

describe_hidden_rows <- function(exports) {
  has_hidden_rows <- vapply(exports, function(export) export$has_hidden_rows, NA)
  if (!any(has_hidden_rows)) return(invisible())
  message(
    "Some rows were not displayed when these files were exported. Their totals include those ",
    "rows, so the categories may not add up to the total. Files: ",
    shorten_list(list_files(exports[has_hidden_rows]))
  )
}

# Files with different names are meant to differ, so only files that share a name are compared
warn_different_filters <- function(exports, groups) {
  not_shared <- unique(unlist(lapply(split(exports, rep_len(groups, length(exports))), find_unshared_filters)))
  if (!length(not_shared)) return(invisible())
  has_them <- vapply(exports, function(export) any(not_shared %in% export$filters), NA)
  warning(
    "These files do not all have the same filters, so their numbers may describe different ",
    "groups of people.\nFilters that only some files have: ",
    shorten_list(strtrim(not_shared, 100)), ".\nFiles that have them: ",
    shorten_list(list_files(exports[has_them])),
    ".\nTo see every filter, use slicer_info(). If the files are meant to differ, give each one ",
    "a name, such as read_slicer(c(women = \"women.xlsx\", men = \"men.xlsx\")).", call. = FALSE
  )
}

find_unshared_filters <- function(exports) {
  filters <- lapply(exports, function(export) export$filters)
  setdiff(unlist(filters), Reduce(intersect, filters))
}

list_files <- function(exports) {
  vapply(exports, function(export) get_source_file(export$table), "")
}

# readxl does not say how Excel displays a number, so 93.25% stored as 0.9325 looks like a
# plain number. Some real measures are also between 0 and 1, so this cannot stop.
warn_small_percentages <- function(tables) {
  is_small <- vapply(tables, function(table) {
    values <- table$value[!is.na(table$value)]
    grepl("%|percent", table$measure[1], ignore.case = TRUE) && !any(has_percent_sign(table)) &&
      any(values > 0 & values < 1) && all(values >= 0 & values <= 1)
  }, NA)
  if (!any(is_small)) return(invisible())
  warning(
    "The measure sounds like a percentage, but the numbers are all between 0 and 1 and have ",
    "no % sign. They may be 100 times too small: Excel can store 93.25% as 0.9325.\n",
    "To check, compare a number in the table with the same cell in Excel. If they differ, ",
    "export the file again and do not save it in Excel.\nFiles: ",
    shorten_list(vapply(tables[is_small], get_source_file, "")), call. = FALSE
  )
}

get_source_file <- function(table) table$source_file[1]

get_slice_names <- function(table) setdiff(names(table), fixed_columns)

# Columns that users add come after `period_start`, so they are not mistaken for slices.
find_slice_columns <- function(data) {
  position <- seq_along(data)
  names(data)[position > match("measure", names(data)) &
                position < match("period_start", names(data))]
}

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
