#' Work out rates from two exports
#'
#' Divides the counts in one table by the counts in another, such as patients with flu by
#' all patients. Export the two tables from Slicer Dicer with the same slices and dates.
#'
#' @section Before you start:
#' * The filters should differ only in the condition you are studying. The dates should be
#'   the same. [slicer_info()] shows both.
#' * Everyone in the first table must also be in the second. If a count is larger than the
#'   one it is divided by, `add_rate()` stops.
#' * Both tables need counts, not percentages or averages.
#'
#' @section Masked counts:
#' A count that said `10 or fewer` has no rate, because it can be anything from 0 to 10.
#' `rate_min` and `rate_max` give the lowest and highest the rate could be. If your finding
#' holds at both, the masked counts do not change it.
#'
#' If the count it is divided by is masked, there is no rate and no range. For more, see
#' `vignette("masked", package = "tidyslicer")`.
#'
#' @section The confidence interval:
#' `ci_low` and `ci_high` are a 95% confidence interval, worked out with Wilson's method. It
#' shows how much a rate could vary by chance alone. It does not cover other problems, such
#' as missing diagnoses. It is too narrow if one person can be counted more than once, as
#' with encounters.
#'
#' @section Totals:
#' "None of the above" means everyone who is not in a category listed in the same file. So
#' "Total" and "None of the above" get a rate only if the two files list the same categories
#' for that period, and the row is not repeated in another file.
#'
#' @param data A table from [read_slicer()] with the counts to divide, such as patients with
#'   flu.
#' @param denominator A table from [read_slicer()] with the counts to divide by, such as all
#'   patients.
#' @param per The size of the group that the rate describes. `100` gives a percentage, and
#'   `1000` gives a rate per 1,000.
#'
#' @return `data` with these columns added:
#'   * `denominator`: the count from the second table.
#'   * `rate`: `value` divided by `denominator`, times `per`. It is `NA` if either count is
#'     masked or blank, if there is no matching row, or if `denominator` is 0.
#'   * `ci_low`, `ci_high`: the 95% confidence interval.
#'   * `rate_min`, `rate_max`: the lowest and highest the rate could be. They are the same as
#'     `rate` unless the count is masked.
#'
#' To draw the rates, use `plot_slicer(rates, show = "rate")`. See [plot_slicer()].
#' @export
#' @examples
#' folder <- system.file("extdata", "yearly", package = "tidyslicer")
#' cases <- read_slicer(folder, password = "test-only")
#'
#' # Made-up counts of all patients. Yours would come from a second export.
#' everyone <- cases
#' everyone$value <- 5000
#' everyone$value_raw <- "5000"
#' everyone$masked <- FALSE
#'
#' rates <- add_rate(cases, everyone, per = 1000)
#' rates[c("county_of_residence", "value_raw", "rate", "rate_min", "rate_max")]
#'
#' if (requireNamespace("ggplot2", quietly = TRUE)) {
#'   plot_slicer(rates, show = "rate")
#' }
#'
#' # With your own exports:
#' # cases <- read_slicer("flu.xlsx")
#' # everyone <- read_slicer("all_patients.xlsx")
add_rate <- function(data, denominator, per = 100) {
  check_rate_table(data, "first")
  check_rate_table(denominator, "second")
  check_per(per)
  check_rate_columns(data)
  stop_if_not_a_pair(data, denominator)

  labels <- c(sort(find_slice_columns(data)), "period_start", "period_end")
  matched <- match_denominators(data, denominator, labels)
  stop_if_larger(data, denominator, matched)

  below <- denominator$value[matched]
  data$denominator <- below
  rates <- work_out_rates(data$value, data$masked, below, per)
  data[names(rates)] <- rates
  describe_rates(data, denominator, matched, labels)
  data
}

rate_columns <- c("denominator", "rate", "ci_low", "ci_high", "rate_min", "rate_max")

masked_most <- 10

# From qnorm(0.975), written out so that the package does not need to list stats
z_95 <- 1.959963984540054

check_rate_table <- function(data, which) {
  absent <- setdiff(fixed_columns, names(data))
  if (!is.data.frame(data) || length(absent)) stop_no_column(absent, data)
  if (!length(find_slice_columns(data))) {
    stop(
      "The ", which, " table has no slices between its measure and period_start columns.\n",
      "To fix it, use a table straight from read_slicer(), without moving its columns.",
      call. = FALSE
    )
  }
  if (!any(data$row_type %in% "category")) {
    stop(
      "The ", which, " table has no rows for categories, only for \"Total\" or \"None of the ",
      "above\", or no rows at all.\nTo fix it, check the steps that chose the rows.",
      call. = FALSE
    )
  }
  measures <- unique(data$measure)
  if (length(measures) > 1) {
    stop(
      "The ", which, " table has ", length(measures), " measures, and a rate needs one: ",
      shorten_list(measures), ".\nTo fix it, keep one measure in each table.", call. = FALSE
    )
  }
  if (!all(is_count(data))) {
    stop(
      "The ", which, " table has values that are not counts, such as percentages or averages.\n",
      "To fix it, choose a measure in Slicer Dicer that counts, such as Number of Patients, ",
      "and export the table again.", call. = FALSE
    )
  }
}

# Masked and blank cells pass, because they hold no number
is_count <- function(data) {
  is_known <- !is.na(data$value)
  !is_known | (!grepl("%", data$value_raw, fixed = TRUE) & data$value >= 0 &
                 data$value == round(data$value))
}

check_per <- function(per) {
  if (is.numeric(per) && length(per) == 1 && is.finite(per) && per > 0) return(invisible())
  stop("`per` must be one number above 0, such as 100 or 1000, without a comma.", call. = FALSE)
}

check_rate_columns <- function(data) {
  taken <- intersect(rate_columns, names(data))
  if (!length(taken)) return(invisible())
  stop(
    "Your table already has a column named ", shorten_list(taken), ", so nothing was added.\n",
    "To fix it, use the table as it was before you added rates.", call. = FALSE
  )
}

stop_if_not_a_pair <- function(data, denominator) {
  slices <- lapply(list(data, denominator), function(table) sort(find_slice_columns(table)))
  if (!identical(slices[[1]], slices[[2]])) {
    stop(
      "The two tables have different slices, so their rows cannot be matched.\n",
      "First: ", paste(slices[[1]], collapse = " and "),
      "\nSecond: ", paste(slices[[2]], collapse = " and "),
      "\nTo fix it, export one of them again with the same slices as the other. If only one ",
      "has a group column, name the files in both, or in neither.", call. = FALSE
    )
  }
  if (data$measure[1] == denominator$measure[1]) return(invisible())
  stop(
    "The two tables measure different things.\nFirst: ", data$measure[1],
    "\nSecond: ", denominator$measure[1],
    "\nTo fix it, export one of them again with the same measure as the other. If they do ",
    "count the same thing, and your second table is called everyone, type: everyone$measure <- \"",
    data$measure[1], "\"", call. = FALSE
  )
}

# Gives the row of `denominator` that belongs to each row of `data`
match_denominators <- function(data, denominator, labels) {
  keys <- make_key(data[labels])
  other_keys <- make_key(denominator[labels])
  is_category <- data$row_type %in% "category"
  stop_if_rates_repeat(keys[is_category], "first")
  stop_if_rates_repeat(other_keys[denominator$row_type %in% "category"], "second")

  matched <- match(keys, other_keys)
  if (all(is.na(matched[is_category]))) stop_no_rows_match(data, denominator)
  is_repeated <- keys %in% keys[duplicated(keys)] | keys %in% other_keys[duplicated(other_keys)]
  same_categories <- list_categories(data, labels) == list_categories(denominator, labels)[matched]
  matched[!is_category & (is_repeated | !same_categories %in% TRUE)] <- NA
  matched
}

# An example from each table shows a difference in spelling, such as "FULTON, GA" and "Fulton
# County, Georgia", which are both ways that Slicer Dicer can name a county
stop_no_rows_match <- function(data, denominator) {
  examples <- vapply(list(data, denominator), function(table) {
    strtrim(describe_rows(table[table$row_type %in% "category", ][1, ]), 250)
  }, "")
  stop(
    "The two tables have no rows in common, so there are no rates to work out.\n",
    "A row in the first table: ", examples[1],
    "\nA row in the second table: ", examples[2],
    "\nTo fix it, compare the names and dates above. If the names are written differently, ",
    "or the dates differ, export one table again so that it matches the other.", call. = FALSE
  )
}

stop_if_rates_repeat <- function(keys, which) {
  n <- sum(duplicated(keys))
  if (!n) return(invisible())
  stop(
    n, ngettext(n, " row", " rows"), " in the ", which, " table ",
    ngettext(n, "repeats", "repeat"), " the categories and dates of another row, so the ",
    "right one is not clear.\nTo fix it, use a table straight from read_slicer(), or remove ",
    "the repeated rows.", call. = FALSE
  )
}

# For each row, all the categories that its own file lists for that period. "None of the
# above" depends on these.
list_categories <- function(table, labels) {
  file_and_period <- make_key(table[c("source_file", "period_start", "period_end")])
  is_category <- table$row_type %in% "category"
  categories <- make_key(table[labels])[is_category]
  lists <- vapply(
    split(categories, file_and_period[is_category]),
    function(x) paste(sort(x), collapse = "\n"), ""
  )
  unname(lists[file_and_period])
}

stop_if_larger <- function(data, denominator, matched) {
  below <- denominator$value[matched]
  is_larger <- (data$value > below) %in% TRUE |
    (data$value > masked_most & denominator$masked[matched]) %in% TRUE
  n <- sum(is_larger)
  if (!n) return(invisible())
  stop(
    n, ngettext(n, " count", " counts"), " in the first table ", ngettext(n, "is", "are"),
    " larger than the matching count in the second, so this is not a share of the same people.\n",
    "To fix it, check that the tables are the right way round: the smaller group goes first, ",
    "as in add_rate(cases, everyone). Then check that their filters differ only in the ",
    "condition, with slicer_info().", call. = FALSE
  )
}

work_out_rates <- function(value, masked, below, per) {
  below[below %in% 0] <- NA
  share <- value / below
  center <- (value + z_95^2 / 2) / (below + z_95^2)
  half_width <- z_95 * sqrt(below * share * (1 - share) + z_95^2 / 4) / (below + z_95^2)
  most <- ifelse(masked, pmin(masked_most, below) / below, share)
  least <- ifelse(masked, 0 * below, share)
  list(
    rate = per * share,
    # Rounding can put an end just outside the possible range
    ci_low = per * pmax(center - half_width, 0),
    ci_high = per * pmin(center + half_width, 1),
    rate_min = per * least,
    rate_max = per * most
  )
}

describe_rates <- function(data, denominator, matched, labels) {
  is_category <- data$row_type %in% "category"
  has_range <- is.na(data$rate) & !is.na(data$rate_max)
  is_unmatched <- is_category & is.na(matched)
  is_extra <- denominator$row_type %in% "category" &
    !make_key(denominator[labels]) %in% make_key(data[labels])
  message(
    "Rows for categories: ", sum(is_category), ". With a rate: ",
    sum(is_category & !is.na(data$rate)), ". Masked, with only a lowest and highest rate: ",
    sum(is_category & has_range), ". With neither: ",
    sum(is_category & is.na(data$rate_max)), ".",
    if (any(is_extra)) {
      paste0(
        "\nOnly in the second table: ", sum(is_extra), ". These are not in the result. A row ",
        "that is missing from the first table does not mean zero."
      )
    }
  )
  if (!any(is_unmatched)) return(invisible())
  warning(
    sum(is_unmatched), ngettext(sum(is_unmatched), " row has", " rows have"), " no match in ",
    "the second table, so there is no rate: ",
    shorten_list(describe_rows(data[is_unmatched, ])),
    ".\nTo fix it, export the second table again with the same categories and dates.",
    call. = FALSE
  )
}

describe_rows <- function(data) {
  slices <- lapply(as.list(data[find_slice_columns(data)]), as.character)
  period <- describe_period(data$period_start, data$period_end)
  paste0(do.call(paste, c(unname(slices), sep = ", ")), " (", period, ")")
}
