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
  if (!column %in% names(data)) stop_no_column(column, data)
  if ("fips" %in% names(data)) {
    stop(
      "Your table already has a column named fips. If it holds something else, rename ",
      "that column first.", call. = FALSE
    )
  }
  matched <- match_areas(data[[column]])
  warn_unmatched(matched$unmatched)
  data$fips <- matched$fips
  data
}

oldest_versions <- c(ggplot2 = "3.5.0", usmapdata = "1.0.0")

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
  level <- if (any(grepl(",", names, fixed = TRUE))) "counties" else "states"
  year <- NULL
  fips <- find_fips(names, level, year)
  if (level == "counties") {
    in_connecticut <- find_state(names) %in% "CT"
    old_fips <- find_fips(names[in_connecticut], level, old_connecticut_year)
    if (any(is.na(fips[in_connecticut]) & !is.na(old_fips))) {
      year <- old_connecticut_year
      fips <- find_fips(names, level, year)
    }
    tell_if_ambiguous(names, year)
  }
  stop_if_same_area(names, fips)
  list(
    fips = fips[match(labels, names)], level = level, year = year,
    unmatched = names[is.na(fips)]
  )
}

find_fips <- function(names, level, year) {
  areas <- usmapdata::fips_data(level, data_year = year)
  if (level == "states") {
    by_name <- match(clean_name(names), clean_name(areas$full))
    by_letters <- match(toupper(trimws(names)), areas$abbr)
    return(areas$fips[ifelse(is.na(by_name), by_letters, by_name)])
  }
  area_keys <- paste(areas$abbr, clean_name(areas$county))
  keys <- make_county_keys(names)
  # Independent cities, such as Norfolk, VA, often appear without the word "city"
  position <- match(keys, area_keys)
  as_city <- match(paste0(keys, "city"), area_keys)
  areas$fips[ifelse(is.na(position), as_city, position)]
}

make_county_keys <- function(names) {
  paste(find_state(names), clean_name(sub(",[^,]*$", "", names)))
}

find_state <- function(names) {
  states <- usmapdata::fips_data("states")
  state <- trimws(sub("^.*,", "", names))
  by_letters <- match(toupper(state), states$abbr)
  by_name <- match(clean_name(state), clean_name(states$full))
  states$abbr[ifelse(is.na(by_letters), by_name, by_letters)]
}

county_endings <- paste0(
  " (county|parish|city and borough|borough|census area|municipality|municipio|",
  "planning region)$"
)

clean_name <- function(x) {
  x <- tolower(trimws(x))
  x <- chartr("\u00e1\u00e9\u00ed\u00f3\u00fa\u00fc\u00f1", "aeiouun", x)
  x <- sub(county_endings, "", x)
  x <- gsub("\\bsaint\\b", "st", x)
  x <- gsub("\\bsainte\\b", "ste", x)
  gsub("[^a-z]", "", x)
}

warn_unmatched <- function(names) {
  if (!length(names)) return(invisible())
  warning(
    length(names), ngettext(length(names), " name does", " names do"),
    " not match a county or state, so the fips column is empty there: ",
    shorten_list(names), ".\nCounties need their state after a comma, such as ",
    "\"FULTON, GA\".", call. = FALSE
  )
}

tell_if_ambiguous <- function(names, year) {
  areas <- usmapdata::fips_data("counties", data_year = year)
  area_keys <- paste(areas$abbr, clean_name(areas$county))
  keys <- make_county_keys(names)
  city_keys <- paste0(keys, "city")
  says_county <- grepl("county *,", names, ignore.case = TRUE)
  unclear <- names[
    keys %in% area_keys & city_keys %in% area_keys & !city_keys %in% keys & !says_county
  ]
  if (!length(unclear)) return(invisible())
  message(
    "These names are both a county and a city, and were matched to the county: ",
    paste(unclear, collapse = "; "), "."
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
