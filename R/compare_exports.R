#' Compare two exports of the same data
#'
#' Shows which cells changed between two exports, such as one from June and one from
#' December. Numbers in Cosmos for past dates can change, because organizations keep adding
#' and correcting records.
#'
#' Cells are matched when their measure, slices and dates are the same. "Total" and "None
#' of the above" are left out, because they depend on what else is in the export.
#'
#' A warning says if the two exports have different filters, because a difference could then
#' come from the filters. An export does not list every setting, so also check in Slicer Dicer
#' that the measure was set up the same way.
#'
#' @param old,new The file or folder with the older export, and the one with the newer
#'   export, inside quotes.
#' @inheritParams read_slicer
#'
#' @return A table with one row for each cell that is in either export: the measure, the
#'   slices, the dates and
#' \describe{
#'   \item{old, new}{The value in each export.}
#'   \item{change}{`new` minus `old`. For percentages, this is in percentage points. It is
#'     `NA` unless both exports have a value.}
#'   \item{old_masked, new_masked}{Did the cell say `10 or fewer`, meaning 0 to 10?}
#'   \item{status}{`"same"`, `"changed"`, `"masked or blank in one"`, `"only in old"` or
#'     `"only in new"`. Two masked cells are `"same"`, although the counts behind them can
#'     differ.}
#' }
#' @export
#' @examples
#' folder <- system.file("extdata", "yearly", package = "tidyslicer")
#' old <- file.path(folder, "yearly_1.xlsx")
#' compare_exports(old, new = folder, password = "test-only")
compare_exports <- function(old, new, password = NULL) {
  check_compared_path(old, "old")
  check_compared_path(new, "new")
  old_rows <- read_slicer(old, password)
  new_rows <- read_slicer(new, password)
  old_table <- keep_categories(old_rows)
  new_table <- keep_categories(new_rows)
  stop_if_not_comparable(old_table, new_table)
  # Totals can show the unit when every category is masked
  stop_if_units_differ(c(split_files(old_rows, "old"), split_files(new_rows, "new")))

  old_info <- slicer_info(old, password)
  new_info <- slicer_info(new, password)
  warn_different_settings(old_info, new_info)

  cells <- match_cells(old_table, new_table)
  describe_changes(cells, old_info, new_info)
  cells[names(cells) != "is_percent"]
}

check_compared_path <- function(path, name) {
  # Settings are compared for all files together, so a mix-up between groups would be missed
  if (!is.null(names(path)) && !is.data.frame(path)) {
    stop(
      "compare_exports() cannot use files with names, such as c(women = \"women.xlsx\").\n",
      "To fix it, compare one group at a time, without names.", call. = FALSE
    )
  }
  if (is.character(path) && length(path) && !anyNA(path)) return(invisible())
  stop(
    "`", name, "` must be the name of a file or folder, inside quotes, such as ",
    "\"june_exports\". It cannot be a table from read_slicer(), because a table does not ",
    "hold the filters.", call. = FALSE
  )
}

keep_categories <- function(table) table[table$row_type == "category", ]

# The old and new file often have the same name
split_files <- function(table, age) {
  table$source_file <- paste0(table$source_file, " (", age, ")")
  unname(split(table, table$source_file))
}

stop_if_not_comparable <- function(old, new) {
  old_slices <- describe_slices(old)
  new_slices <- describe_slices(new)
  if (old_slices != new_slices) {
    abort(
      "tidyslicer_not_comparable", "The two exports have different slices, so their cells ",
      "cannot be matched.\nOld: ", old_slices, "\nNew: ", new_slices,
      "\nTo fix it, export one of them again with the same slices as the other."
    )
  }
  if (any(make_row_key(old) %in% make_row_key(new))) return(invisible())
  abort(
    "tidyslicer_not_comparable", "The two exports have no cells in common.\n",
    "To fix it, check that they have the same measure, places and dates.\n",
    "Old: ", describe_contents(old), "\nNew: ", describe_contents(new)
  )
}

describe_contents <- function(table) {
  if (!nrow(table)) return("nothing except totals")
  paste0(
    shorten_list(unique(table$measure)), ", ", min(table$period_start), " to ",
    max(table$period_end)
  )
}

warn_different_settings <- function(old, new) {
  settings <- c(
    filters = "Filters", data_model = "Data model", population_base = "Population base",
    date_basis = "Date basis"
  )
  lines <- unlist(lapply(names(settings), function(setting) {
    old_values <- unique(unlist(old[[setting]]))
    new_values <- unique(unlist(new[[setting]]))
    c(
      describe_extra(settings[[setting]], setdiff(old_values, new_values), "old"),
      describe_extra(settings[[setting]], setdiff(new_values, old_values), "new")
    )
  }))
  if (!length(lines)) return(invisible())
  warning(
    "The two exports have different settings, so some changes may come from those and not ",
    "from Cosmos:\n", paste(lines, collapse = "\n"), call. = FALSE
  )
}

describe_extra <- function(setting, values, export) {
  if (!length(values)) return(NULL)
  values[is.na(values)] <- "(none)"
  paste0(setting, " only in ", export, ": ", shorten_list(values, room = 100))
}

match_cells <- function(old, new) {
  old_keys <- make_row_key(old)
  new_keys <- make_row_key(new)
  labels <- c("measure", get_slice_names(old), "period_start", "period_end")
  is_added <- !new_keys %in% old_keys
  cells <- rbind(old[labels], new[is_added, labels])
  in_old <- match(c(old_keys, new_keys[is_added]), old_keys)
  in_new <- match(c(old_keys, new_keys[is_added]), new_keys)

  cells$old <- old$value[in_old]
  cells$new <- new$value[in_new]
  cells$change <- cells$new - cells$old
  cells$old_masked <- old$masked[in_old]
  cells$new_masked <- new$masked[in_new]
  cells$status <- find_status(cells, is.na(in_old), is.na(in_new))
  cells$is_percent <- grepl("%", old$value_raw[in_old], fixed = TRUE) &
    grepl("%", new$value_raw[in_new], fixed = TRUE)
  cells
}

find_status <- function(cells, not_in_old, not_in_new) {
  has_both <- !is.na(cells$change)
  has_neither <- is.na(cells$old) & is.na(cells$new)
  is_same <- (has_both & cells$change == 0) |
    (has_neither & cells$old_masked == cells$new_masked)
  status <- ifelse(has_both, "changed", "masked or blank in one")
  status[is_same %in% TRUE] <- "same"
  status[not_in_old] <- "only in new"
  status[not_in_new] <- "only in old"
  status
}

describe_changes <- function(cells, old_info, new_info) {
  count <- function(status) sum(cells$status == status)
  up <- sum(cells$change > 0, na.rm = TRUE)
  down <- sum(cells$change < 0, na.rm = TRUE)
  message(
    "Old: ", describe_export_dates(old_info), ". New: ", describe_export_dates(new_info), ".\n",
    "Cells with a value in both: ", sum(!is.na(cells$change)), ". Higher in new: ", up,
    ". Lower in new: ", down, ".", describe_sizes(cells), "\n",
    "Masked or blank in only one, or masked in one and blank in the other: ",
    count("masked or blank in one"), ".\n",
    "Only in old: ", count("only in old"), ". Only in new: ", count("only in new"), "."
  )
}

describe_export_dates <- function(info) {
  dates <- sort(unique(info$export_date))
  if (!length(dates)) return("no export date")
  paste("exported", paste(unique(range(dates)), collapse = " to "))
}

describe_sizes <- function(cells) {
  sizes <- abs(cells$change[cells$is_percent & !is.na(cells$change)])
  if (!length(sizes)) return("")
  limits <- c(1, 5, 10)
  counts <- vapply(limits, function(limit) sum(sizes > limit), 0L)
  paste0(
    "\nChanged by more than 1 percentage point: ", counts[1], ", more than 5: ", counts[2],
    ", more than 10: ", counts[3], "."
  )
}
