#' Count masked and blank cells
#'
#' Counts only rows whose `row_type` is `category`, so "Total" and "None of the
#' above" are left out.
#'
#' @section Masked counts that can be worked out:
#' A masked count is not hidden if a reader can work it out. For example, if a table shows
#' the total and every county but one, subtracting gives the last county. `can_work_out`
#' counts these cells, and a warning names them. Hide the total or one more category before
#' you share the table.
#'
#' The check uses the "Total" rows, so use the table before you remove them. It assumes that
#' each patient is in only one category, and that every category is in the table. That may not
#' be true for slices such as race.
#'
#' The check does not find everything. Percentages, and other tables you share, can also
#' reveal a count. When a few masked cells add up to a small number, that number may need
#' hiding too.
#'
#' @param data A table from [read_slicer()], with its "Total" rows.
#' @param by Names of the columns to group by, such as `"county_of_residence"`.
#'
#' @return A table with the `by` columns and:
#' \describe{
#'   \item{cells}{Number of cells.}
#'   \item{masked}{Cells that said `10 or fewer`, meaning 0 to 10.}
#'   \item{blank}{Cells that were empty, or that held an Excel error such as `#N/A`.}
#'   \item{pct_missing}{Masked and blank cells as a percentage of all cells.}
#'   \item{can_work_out}{Masked cells whose count can be worked out from the other cells. It
#'     is `NA` if some masked cells could not be checked, such as when the "Total" rows are
#'     missing or the values are percentages.}
#' }
#' @export
#' @examples
#' folder <- system.file("extdata", "yearly", package = "tidyslicer")
#' counts <- read_slicer(folder, password = "test-only")
#' slicer_masking(counts)
#' slicer_masking(counts, by = "county_of_residence")
slicer_masking <- function(data, by = c("source_file", "period_start", "period_end")) {
  check_masking_columns(data, by)
  data <- tibble::as_tibble(data)
  can_work_out <- find_revealed_cells(data)
  is_category <- data$row_type %in% "category"
  categories <- data[is_category, ]
  is_blank <- is.na(categories$value) & !categories$masked

  # Levels follow the order of first appearance, so that the counts line up with
  # the rows kept in `result`.
  key <- make_key(categories[by])
  group <- factor(key, levels = unique(key))

  result <- categories[!duplicated(key), by]
  result$cells <- as.integer(table(group))
  result$masked <- count_true(categories$masked, group)
  result$blank <- count_true(is_blank, group)
  result$pct_missing <- 100 * (result$masked + result$blank) / result$cells
  result$can_work_out <- count_true(categories$masked & can_work_out[is_category], group)
  warn_revealed_cells(data[can_work_out %in% TRUE, ])
  result
}

check_masking_columns <- function(data, by) {
  if (!is.character(by) || !length(by)) {
    stop(
      "`by` must be one or more column names, inside quotes, such as ",
      "\"county_of_residence\".", call. = FALSE
    )
  }
  taken <- intersect(by, c("cells", "masked", "blank", "pct_missing", "can_work_out"))
  if (length(taken)) {
    stop(
      "`by` cannot include ", taken[1], ", because the summary has its own column with ",
      "that name. To fix it, choose another column, such as \"county_of_residence\".",
      call. = FALSE
    )
  }
  needed <- c(by, "value", "masked", "row_type")
  absent <- setdiff(needed, names(data))
  if (length(absent)) {
    stop_no_column(absent, data)
  }
}

count_true <- function(x, group) as.integer(tapply(x, group, sum))

# TRUE if a masked cell can be worked out, FALSE if not, and NA if it was not checked.
# There is one pass, so a cell that can be found only after working out another is missed.
find_revealed_cells <- function(data) {
  revealed <- rep(NA, nrow(data))
  if (length(setdiff(fixed_columns, names(data)))) return(revealed)
  slices <- find_slice_columns(data)
  is_whole <- is_count(data)
  for (slice in slices) {
    others <- c("source_file", "measure", setdiff(slices, slice), "period_start", "period_end")
    for (rows in split(seq_len(nrow(data)), make_key(data[others]))) {
      labels <- as.character(data[[slice]][rows])
      if (!"Total" %in% labels || length(rows) < 2 || anyDuplicated(labels)) next
      if (!all(is_whole[rows])) next
      found <- find_revealed(data$value[rows], data$masked[rows], labels %in% "Total")
      revealed[rows] <- revealed[rows] %in% TRUE | found
    }
  }
  revealed
}

# The masked parts must add up to the total less the known parts. They are revealed when
# only one answer is possible.
find_revealed <- function(value, masked, is_total) {
  nothing <- rep(FALSE, length(value))
  if (any(is.na(value) & !masked)) return(nothing)
  parts <- masked & !is_total
  known <- sum(value[!masked & !is_total])
  total <- if (masked[is_total]) c(0, masked_most) else rep(value[is_total], 2)
  least <- max(0, total[1] - known)
  most <- min(masked_most * sum(parts), total[2] - known)
  if (least != most) return(nothing)
  all_same <- sum(parts) == 1 || most %in% c(0, masked_most * sum(parts))
  (parts & all_same) | (masked & is_total)
}

warn_revealed_cells <- function(cells) {
  n <- nrow(cells)
  if (!n) return(invisible())
  labels <- describe_rows(cells)
  is_shared <- labels %in% labels[duplicated(labels)]
  labels[is_shared] <- paste(labels, "in", cells$source_file)[is_shared]
  warning(
    n, ngettext(n, " masked cell", " masked cells"), " can be worked out from the other cells: ",
    shorten_list(labels),
    ".\nThis is so if each patient is in only one category, and every category is in the table.",
    "\nTo fix it before you share the table, also hide the total, or one more category for the ",
    "same dates. See ?slicer_masking.", call. = FALSE
  )
}
