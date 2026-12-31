#' Add the census population of each county or state
#'
#' Downloads how many people live in each county or state, and adds it to your table. You
#' can then work out what share of them are in Cosmos. Needs the tidycensus package and an
#' internet connection. Nothing from your table is sent.
#'
#' @section The two sources:
#' * `"pep"` is the Population Estimates Program. It starts in 2020 and does not need a key.
#' * `"acs"` is the American Community Survey. Each number has a margin of error and combines
#'   five years, so `year = 2024` means 2020 to 2024. It needs a free key from
#'   <https://api.census.gov/data/key_signup.html>. Save it in your `.Renviron` file, on its
#'   own line, as `CENSUS_API_KEY=your_key`. Then restart R.
#'
#' @section Ages:
#' The age groups are `"0 to 4"`, `"5 to 9"` and so on up to `"80 to 84"`, then
#' `"85 and older"`. Name more than one to add them together, such as
#' `c("5 to 9", "10 to 14")`. Other ages, such as 5 to 6, are not available.
#'
#' @section Places that do not match:
#' Rows with no `fips` code, such as "Total", get `NA`. So does a place that is not in the
#' census table, and a warning says which. Connecticut replaced its counties in 2022. If your
#' table and the census year use different ones, `add_population()` stops.
#'
#' @param data A table from [add_fips()].
#' @param year The census year, such as `2024`. Every row gets the population of this year.
#'   A message says if some of your periods are in other years.
#' @param ages The age groups to count, or `"all"`.
#' @param source `"pep"` or `"acs"`.
#'
#' @return `data` with these columns added:
#'   * `population`: the number of people.
#'   * `population_margin`: only for `"acs"`. The census is 90% confident that the true
#'     number is within this many people of `population`. It is `NA` if the census gives none.
#'   * `population_source`: the source, year and ages.
#' @export
#' @examples
#' \dontrun{
#' counts <- add_fips(read_slicer("my_exports"))
#' counts <- add_population(counts, year = 2024, ages = "5 to 9")
#' counts$share <- 100 * counts$value / counts$population
#' }
add_population <- function(data, year, ages = "all", source = "pep") {
  if (!is.data.frame(data) || !"fips" %in% names(data)) {
    stop_no_column("fips", data, "add it first, with counts <- add_fips(counts)")
  }
  check_new_columns(data)
  check_population_source(source)
  if (missing(year)) year <- NULL
  check_census_year(year, source)
  check_ages(ages)
  check_package("tidycensus", "Census populations need")

  level <- find_fips_level(data$fips)
  groups <- if (source == "pep") download_estimates(level, year) else download_survey(level, year)
  # The estimates for states have no row for all ages
  adds_up_all <- source == "pep" && identical(ages, "all")
  needed <- if (adds_up_all) age_groups else ages
  codes <- if (source == "pep") needed else names(survey_codes)[survey_codes %in% needed]
  census <- total_ages(groups, needed, codes)
  stop_if_other_connecticut(data$fips, census$fips, year)
  warn_not_in_census(setdiff(data$fips, c(census$fips, NA)))
  describe_other_periods(data, year, source)

  position <- match(data$fips, census$fips)
  data$population <- census$population[position]
  if (source == "acs") data$population_margin <- census$margin[position]
  data$population_source <- describe_population(source, year, ages)
  data
}

age_groups <- c(paste(seq(0, 80, 5), "to", seq(4, 84, 5)), "85 and older")

first_estimates_year <- 2020
first_survey_year <- 2009

# The estimates for 2020 to 2024 were all published together. Later years come with their own.
oldest_vintage <- 2024

# Table B01001 splits some ages more finely than the estimates do. Boys and men are rows 3
# to 25, and girls and women are the same groups 24 rows further down.
survey_groups <- c(
  "0 to 4", "5 to 9", "10 to 14", "15 to 19", "15 to 19", "20 to 24", "20 to 24", "20 to 24",
  "25 to 29", "30 to 34", "35 to 39", "40 to 44", "45 to 49", "50 to 54", "55 to 59",
  "60 to 64", "60 to 64", "65 to 69", "65 to 69", "70 to 74", "75 to 79", "80 to 84",
  "85 and older"
)
survey_codes <- c(
  B01001_001 = "all",
  structure(
    rep(survey_groups, 2),
    names = sprintf("B01001_%03d", c(seq_along(survey_groups) + 2, seq_along(survey_groups) + 26))
  )
)

check_new_columns <- function(data) {
  taken <- intersect(c("population", "population_margin", "population_source"), names(data))
  if (!length(taken)) return(invisible())
  stop(
    "Your table already has a column named ", taken[1], ".\n",
    "To fix it, use the table from before you added the population, or rename that column.",
    call. = FALSE
  )
}

check_population_source <- function(source) {
  if (identical(source, "pep") || identical(source, "acs")) return(invisible())
  stop(
    "`source` must be \"pep\" for the Population Estimates Program, or \"acs\" for the ",
    "American Community Survey.", call. = FALSE
  )
}

check_census_year <- function(year, source) {
  is_year <- is.numeric(year) && length(year) == 1 && is.finite(year) && year == round(year)
  if (!is_year) {
    stop("`year` must be one census year, without quotes, such as year = 2024.", call. = FALSE)
  }
  first <- if (source == "pep") first_estimates_year else first_survey_year
  if (year >= first) return(invisible())
  stop(
    "`year` is ", year, ", but source = \"", source, "\" starts in ", first, ".\n",
    "To fix it, use a later year",
    if (source == "pep" && year >= first_survey_year) ", or use source = \"acs\"", ".",
    call. = FALSE
  )
}

check_ages <- function(ages) {
  if (identical(ages, "all")) return(invisible())
  is_known <- ages %in% age_groups
  if (length(ages) && all(is_known) && !anyDuplicated(ages)) return(invisible())
  stop(
    if (any(!is_known)) paste0("The census has no age group named ", shorten_list(ages[!is_known]), ".\n"),
    "`ages` must be \"all\", or one or more different groups, inside quotes: ",
    paste0("\"", age_groups, "\"", collapse = ", "), ".\n",
    "For ages inside a group, such as 5 to 6, use the whole group, then decide how to split it.",
    call. = FALSE
  )
}

find_fips_level <- function(fips) {
  lengths <- unique(nchar(fips[!is.na(fips)]))
  if (identical(lengths, 5L)) return("county")
  if (identical(lengths, 2L)) return("state")
  stop(
    "The fips column must hold codes for only counties (5 digits) or only states (2 digits), ",
    "as text.\n",
    "To fix it, remove that column and make it again with counts <- add_fips(counts).",
    call. = FALSE
  )
}

download_estimates <- function(level, year) {
  table <- download_census(tidycensus::get_estimates(
    geography = level, product = "characteristics", breakdown = "AGEGROUP",
    breakdown_labels = TRUE, vintage = max(year, oldest_vintage), year = year
  ))
  ages <- sub(" years", "", sub("^Age ", "", as.character(table$AGEGROUP)))
  data.frame(
    fips = table$GEOID, code = ages, ages = ages, population = table$value, margin = NA_real_
  )
}

download_survey <- function(level, year) {
  if (!nzchar(Sys.getenv("CENSUS_API_KEY"))) stop_no_census_key()
  table <- download_census(tidycensus::get_acs(
    geography = level, variables = names(survey_codes), year = year, survey = "acs5"
  ))
  data.frame(
    fips = table$GEOID, code = table$variable, ages = unname(survey_codes[table$variable]),
    population = table$estimate, margin = table$moe
  )
}

download_census <- function(request) {
  tryCatch(suppressMessages(request), error = function(e) {
    # The address in a download error can contain the key
    key <- Sys.getenv("CENSUS_API_KEY")
    reason <- conditionMessage(e)
    if (nzchar(key)) reason <- gsub(key, "(your key)", reason, fixed = TRUE)
    stop(
      "The census table could not be downloaded.\n",
      "To fix it, check your internet connection and try again. If that does not help, try ",
      "an earlier year, because the newest one may not be out yet.\n",
      "The reason given was: ", substr(squish(reason), 1, 400), call. = FALSE
    )
  })
}

stop_no_census_key <- function() {
  stop(
    "The American Community Survey needs a free census key, and R cannot find one.\n",
    "To fix it, ask for a key at https://api.census.gov/data/key_signup.html. Then type ",
    "usethis::edit_r_environ() in the R console, add the line CENSUS_API_KEY=your_key, save ",
    "the file and restart R. In RStudio, choose Session > Restart R.\n",
    "Or use source = \"pep\", which needs no key.", call. = FALSE
  )
}

# `codes` are the rows that each place must have once. A row that is there twice would count
# its people twice.
total_ages <- function(groups, ages, codes) {
  groups <- groups[groups$ages %in% ages, ]
  is_complete <- nrow(groups) > 0 && all(groups$code %in% codes) &&
    !anyDuplicated(groups[c("fips", "code")]) && all(table(groups$fips) == length(codes))
  if (!is_complete) {
    stop(
      "The census table does not have each of the ages you asked for exactly once, so ",
      "nothing was added.\n",
      "To fix it, try another year or source.", call. = FALSE
    )
  }
  by_place <- split(groups, groups$fips)
  data.frame(
    fips = names(by_place),
    population = vapply(by_place, function(place) sum(place$population), 0),
    margin = vapply(by_place, function(place) combine_margins(place$margin, place$population), 0)
  )
}

# The Census Bureau's rule: square, add up and take the root, counting only the largest margin
# among groups with an estimate of zero
combine_margins <- function(margins, estimates) {
  if (anyNA(margins) || anyNA(estimates)) return(NA_real_)
  is_zero <- estimates == 0
  largest_zero <- if (any(is_zero)) max(margins[is_zero])
  sqrt(sum(c(margins[!is_zero], largest_zero)^2))
}

stop_if_other_connecticut <- function(fips, census_fips, year) {
  in_connecticut <- startsWith(fips, "09") & nchar(fips) == 5 & !is.na(fips)
  if (!any(in_connecticut) || any(fips[in_connecticut] %in% census_fips)) return(invisible())
  has_old <- any(startsWith(fips[in_connecticut], "090"))
  stop(
    "Your table has Connecticut's ", if (has_old) "old counties" else "new planning regions",
    ", but the census table for ", year, " has the ", if (has_old) "new planning regions" else "old counties",
    ". Connecticut changed in 2022, and the two cannot be compared.\n",
    "To fix it, ",
    if (has_old) "use source = \"acs\" with year = 2021 or earlier" else "use year = 2022 or later",
    ", or leave Connecticut out of your table.", call. = FALSE
  )
}

warn_not_in_census <- function(fips) {
  if (!length(fips)) return(invisible())
  warning(
    length(fips), ngettext(length(fips), " place is", " places are"), " not in the census ",
    "table, so the population is empty there. Look for these codes in the fips column: ",
    shorten_list(fips), ".", call. = FALSE
  )
}

describe_other_periods <- function(data, year, source) {
  if (!all(c("period_start", "period_end") %in% names(data))) return(invisible())
  periods <- unique(as.data.frame(data)[c("period_start", "period_end")])
  first_year <- if (source == "acs") year - 4 else year
  is_outside <- find_year(periods$period_start) < first_year | find_year(periods$period_end) > year
  n_outside <- sum(is_outside, na.rm = TRUE)
  if (!n_outside) return(invisible())
  message(
    n_outside, " of the ", nrow(periods), " periods in your table ",
    ngettext(n_outside, "is", "are"), " partly or fully outside the census year, ",
    describe_census_years(source, year), ". Every row still gets that population."
  )
}

# Dates are text in a table that was saved as a CSV file and read back in
find_year <- function(date) as.integer(format(as.Date(date, format = "%Y-%m-%d"), "%Y"))

describe_census_years <- function(source, year) {
  if (source == "acs") paste(year - 4, "to", year) else as.character(year)
}

describe_population <- function(source, year, ages) {
  name <- if (source == "acs") "American Community Survey" else "Population Estimates Program"
  paste0(
    name, ", ", describe_census_years(source, year), ", ",
    if (identical(ages, "all")) "all ages" else paste("ages", paste(ages, collapse = " and "))
  )
}
