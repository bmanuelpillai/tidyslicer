#' Split county names from states
#'
#' Splits names such as `"FULTON, GA"` at the last comma. Names are not corrected
#' or changed in any other way.
#'
#' @param data A table from [read_slicer()].
#' @param column Name of the column to split.
#'
#' @return `data` with two more columns, `county` and `state`. Both are `NA` for
#'   "Total", "None of the above" and any name without a comma.
#' @export
#' @examples
#' split_county(data.frame(county_of_residence = c("FULTON, GA", "Total")))
split_county <- function(data, column = "county_of_residence") {
  if (!is.character(column) || length(column) != 1 || is.na(column)) {
    stop(
      "`column` must be the name of one column, inside quotes, such as ",
      "\"county_of_residence\".", call. = FALSE
    )
  }
  if (missing(column) && !column %in% names(data)) {
    stop_no_column(column, data, advice_name_column)
  }
  if (!column %in% names(data)) {
    stop_no_column(column, data)
  }
  if (any(c("county", "state") %in% names(data))) {
    stop(
      "Your table already has a column named county or state. It may already be split. ",
      "If not, rename that column first.", call. = FALSE
    )
  }
  full_name <- data[[column]]
  has_comma <- grepl(",", full_name, fixed = TRUE)
  data$county <- trimws(sub(",[^,]*$", "", full_name))
  data$state <- trimws(sub("^.*,", "", full_name))
  data$county[!has_comma] <- NA
  data$state[!has_comma] <- NA
  data
}
