#' Count masked and blank cells
#'
#' Counts only rows whose `row_type` is `category`, so "Total" and "None of the
#' above" are left out.
#'
#' @param data A table from [read_slicer()].
#' @param by Names of the columns to group by, such as `"county_of_residence"`.
#'
#' @return A table with the `by` columns and:
#' \describe{
#'   \item{cells}{Number of cells.}
#'   \item{masked}{Cells that said `10 or fewer`, meaning 0 to 10.}
#'   \item{blank}{Cells that were empty, or that held an Excel error such as `#N/A`.}
#'   \item{pct_missing}{Masked and blank cells as a percentage of all cells.}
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
  categories <- data[data$row_type %in% "category", ]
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
  result
}

check_masking_columns <- function(data, by) {
  if (!is.character(by) || !length(by)) {
    stop(
      "`by` must be one or more column names, inside quotes, such as ",
      "\"county_of_residence\".", call. = FALSE
    )
  }
  taken <- intersect(by, c("cells", "masked", "blank", "pct_missing"))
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
