#' Show what each export contains
#'
#' Reads the details above the table in each export, such as its filters and dates.
#'
#' @section Filters that hold several choices:
#' One filter can hold several choices, such as `Diagnosis (All): Asthma, Hypertension`. The
#' file does not say whether patients had to have all of them or any of them, so two exports
#' that differ only in that look the same here. Write down which one you chose.
#'
#' @inheritParams read_slicer
#' @param include_user Add `export_user`, the full name of the person who made the
#'   export?
#'
#' @return A table with one row per file: `source_file`, `session_title`,
#'   `session_id`, `data_model`, `population_base`, `filters` (see the example),
#'   `date_start`, `date_end`, `date_basis`, `measure` and `export_date`. With
#'   `include_user = TRUE` there is also `export_user`. Details missing from an export
#'   are `NA`.
#' @inheritSection read_slicer Unlocked copies
#' @export
#' @examples
#' folder <- system.file("extdata", "yearly", package = "tidyslicer")
#' info <- slicer_info(folder, password = "test-only")
#' info
#'
#' # All the filters of the first file
#' info$filters[[1]]
slicer_info <- function(path, password = NULL, include_user = FALSE) {
  if (!isTRUE(include_user) && !isFALSE(include_user)) {
    stop("`include_user` must be TRUE or FALSE, without quotes.", call. = FALSE)
  }
  rows <- read_each(path, password, make_info_row)
  info <- do.call(rbind, rows)
  if (!include_user) info$export_user <- NULL
  info
}

# Takes `cells` only because read_each() passes it to every function
make_info_row <- function(cells, header, source_file) {
  tibble::tibble(
    source_file = source_file,
    session_title = header$session_title,
    session_id = header$session_id,
    data_model = header$data_model,
    population_base = header$population_base,
    filters = list(header$filters),
    date_start = header$date_start,
    date_end = header$date_end,
    date_basis = header$date_basis,
    measure = header$measure,
    export_date = header$export_date,
    export_user = header$export_user
  )
}
