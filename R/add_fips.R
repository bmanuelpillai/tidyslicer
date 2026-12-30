#' Add FIPS codes to counties or states
#'
#' Adds the standard number that the US Census gives each county or state. Use it to
#' join an export to other data, because county names are often spelled differently.
#' Needs the usmapdata package.
#'
#' @section How names are matched:
#' County names must have their state after a comma, such as `"FULTON, GA"`. Capital
#' letters, spaces, periods and accents do not matter, "Saint" is the same as "St.",
#' and endings such as "County" or "Parish" can be left out.
#'
#' Names are never guessed. A name that does not match gets `NA`, and a warning lists it.
#'
#' A few names, such as Baltimore, MD, are both a county and a city. If a name does not
#' say which, it is matched to the county, and a message says so.
#'
#' Connecticut replaced its counties with planning regions in 2022. Both are matched,
#' but one table cannot use both.
#'
#' Counties that no longer exist are not matched, apart from Connecticut's. For example,
#' Valdez-Cordova, AK was split into Chugach and Copper River in 2019, but exports can still
#' list it. If you need its old code, add it yourself after `add_fips()`. If your table is
#' called counts, type:
#'
#' `counts$fips[counts$county_of_residence == "VALDEZ-CORDOVA, AK"] <- "02261"`
#'
#' Newer census data and maps do not have this code, so the area still gets no population
#' for recent years and is not drawn on a map.
#'
#' States can be full names or two letters, such as `"Georgia"` or `"GA"`. One table cannot
#' mix counties and states. If it does, only the counties are matched.
#'
#' @param data A table from [read_slicer()].
#' @param column Name of the column that holds the counties or states.
#'
#' @return `data` with one more column, `fips`. It is text, because some codes start
#'   with a zero. It is `NA` for "Total", "None of the above" and names that do not match.
#' @export
#' @examplesIf requireNamespace("usmapdata", quietly = TRUE)
#' add_fips(data.frame(county_of_residence = c("FULTON, GA", "DE KALB, GA", "Total")))
#' add_fips(data.frame(state = c("Georgia", "Alabama")), column = "state")
add_fips <- function(data, column = "county_of_residence") {
  check_package("usmapdata", "FIPS codes need")
  if (!is.character(column) || length(column) != 1 || is.na(column)) {
    stop(
      "`column` must be the name of one column, inside quotes, such as ",
      "\"state_of_residence\".", call. = FALSE
    )
  }
  if (missing(column) && !column %in% names(data)) {
    stop_no_column(column, data, advice_name_column)
  }
  if (!column %in% names(data)) stop_no_column(column, data)
  if ("fips" %in% names(data)) {
    stop(
      "Your table already has a column named fips. If it holds something else, rename ",
      "that column first.", call. = FALSE
    )
  }
  matched <- match_areas(data[[column]])
  warn_unmatched(matched$unmatched, matched$level)
  data$fips <- matched$fips
  data
}

oldest_versions <- c(ggplot2 = "3.5.0", tidycensus = "1.8.1", usmapdata = "1.1.0")

check_package <- function(package, needs) {
  oldest <- oldest_versions[[package]]
  if (requireNamespace(package, quietly = TRUE) && utils::packageVersion(package) >= oldest) {
    return(invisible())
  }
  stop(
    needs, " the ", package, " package, version ", oldest, " or later.\n",
    "To fix it, type install.packages(\"", package, "\") in the R console and press ",
    "Enter. Then try again.", call. = FALSE
  )
}

# The last boundaries that have Connecticut's old counties
old_connecticut_year <- 2021

match_areas <- function(labels) {
  labels <- as.character(labels)
  names <- setdiff(unique(labels), c("Total", "None of the above", NA))
  found <- look_up_areas(names)
  if (length(found$both_connecticuts)) stop_mixed_connecticut(found$both_connecticuts)
  stop_if_same_area(names, found$fips)
  ambiguous <- if (found$level == "counties") find_ambiguous(names, found$year)
  if (length(ambiguous)) {
    message(
      "These names are both a county and a city, and were matched to the county: ",
      paste(ambiguous, collapse = "; "), "."
    )
  }
  list(
    fips = found$fips[match(labels, names)], level = found$level, year = found$year,
    unmatched = names[is.na(found$fips)], ambiguous = ambiguous
  )
}

look_up_areas <- function(names) {
  year <- NULL
  fips <- find_fips(names, "counties", year)
  in_connecticut <- find_state(names) %in% "CT"
  both_connecticuts <- NULL
  if (any(in_connecticut)) {
    old_fips <- find_fips(names, "counties", old_connecticut_year)
    is_old <- in_connecticut & is.na(fips) & !is.na(old_fips)
    is_new <- in_connecticut & !is.na(fips)
    if (any(is_old) && any(is_new)) both_connecticuts <- c(names[is_old][1], names[is_new][1])
    if (any(is_old)) {
      year <- old_connecticut_year
      fips <- old_fips
    }
  }
  level <- if (any(!is.na(fips))) "counties" else "states"
  if (level == "states") fips <- find_fips(names, level, year)
  list(fips = fips, level = level, year = year, both_connecticuts = both_connecticuts)
}

# Only names with a comma can be counties, because New York and seven other states share
# their name with one of their own counties
find_fips <- function(names, level, year) {
  areas <- usmapdata::fips_data(level, data_year = year)
  if (level == "states") {
    by_name <- match(clean_name(names), clean_name(areas$full))
    by_letters <- match(toupper(trimws(names)), areas$abbr)
    position <- ifelse(is.na(by_name), by_letters, by_name)
    position[has_comma(names)] <- NA
    return(areas$fips[position])
  }
  keys <- make_county_keys(names)
  # Independent cities, such as Norfolk, VA, often appear without the word "city"
  position <- match(keys, list_county_keys(areas))
  as_city <- match(paste0(keys, "city"), list_city_keys(areas))
  areas$fips[ifelse(is.na(position), as_city, position)]
}

has_comma <- function(names) grepl(",", names, fixed = TRUE)

list_county_keys <- function(areas) paste(areas$abbr, clean_name(areas$county))

# A small "c" marks an independent city. Charles City County, VA is a county.
list_city_keys <- function(areas) {
  ifelse(endsWith(areas$county, " city"), list_county_keys(areas), NA)
}

make_county_keys <- function(names) {
  paste(find_state(names), clean_name(sub(",[^,]*$", "", names)))
}

find_state <- function(names) {
  states <- usmapdata::fips_data("states")
  state <- trimws(sub("^.*,", "", names))
  by_letters <- match(toupper(state), states$abbr)
  by_name <- match(clean_name(state), clean_name(states$full))
  found <- states$abbr[ifelse(is.na(by_letters), by_name, by_letters)]
  found[!has_comma(names)] <- NA
  found
}

county_endings <- paste0(
  " (county|parish|city and borough|borough|census area|municipality|municipio|",
  "planning region)$"
)

clean_name <- function(x) {
  x <- tolower(squish(x))
  x <- chartr("\u00e1\u00e9\u00ed\u00f3\u00fa\u00fc\u00f1", "aeiouun", x)
  x <- sub(county_endings, "", x)
  x <- gsub("\\bsaint\\b", "st", x)
  x <- gsub("\\bsainte\\b", "ste", x)
  gsub("[^a-z]", "", x)
}

warn_unmatched <- function(names, level) {
  if (!length(names)) return(invisible())
  warning(
    length(names), ngettext(length(names), " name does", " names do"),
    " not match a county or state, so the fips column is empty there: ",
    shorten_list(names), ".",
    if (level == "counties") {
      "\nCounties need their state after a comma, such as \"FULTON, GA\"."
    }, call. = FALSE
  )
}

find_ambiguous <- function(names, year) {
  areas <- usmapdata::fips_data("counties", data_year = year)
  keys <- make_county_keys(names)
  city_keys <- paste0(keys, "city")
  says_county <- grepl("county *,", names, ignore.case = TRUE)
  names[
    keys %in% list_county_keys(areas) & city_keys %in% list_city_keys(areas) &
      !city_keys %in% keys & !says_county
  ]
}

stop_mixed_connecticut <- function(names) {
  stop(
    "This table has both kinds of Connecticut names, such as ", paste(names, collapse = " and "),
    ". Connecticut replaced its counties with planning regions in 2022, and the two cannot ",
    "be compared.\n",
    "To fix it, use the exports with the old names and the exports with the new names ",
    "separately.", call. = FALSE
  )
}

stop_if_same_area <- function(names, fips) {
  repeated <- fips %in% fips[duplicated(fips)] & !is.na(fips)
  if (!any(repeated)) return(invisible())
  first <- names[fips %in% fips[repeated][1]]
  stop(
    "These names are the same place, so tidyslicer cannot tell which one to use: ",
    paste(first, collapse = "; "), ".\n",
    "To fix it, use one spelling for each place.", call. = FALSE
  )
}
