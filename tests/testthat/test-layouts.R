pct <- "Vaccinated (%)"
count <- "Number of Patients"

# Each layout is read with and without a Session ID, which moves the table down.
expect_layout <- function(file, ...) {
  for (f in paste0(file, c("", "_id"))) {
    expect_identical(read_test(f), expected(f, ...))
  }
}

test_that("one slice with no dates uses the session's dates", {
  expect_layout(
    "one_slice", count,
    list(county_of_residence = c("MAPLE, GA", "CEDAR, AL", "Total")),
    "2018-01-01", "2020-12-31", c(120, 45, 165), c("120", "45", "165"),
    row_type = c("category", "category", "total")
  )
})

test_that("one slice may word its measure differently from the header", {
  expect_identical(read_test("one_slice_wording"), expected(
    "one_slice_wording", pct, list(county_of_residence = c("MAPLE, GA", "CEDAR, AL", "Total")),
    "2018-01-01", "2020-12-31", c(90.5, NA, 85.25), c("90.5%", NA, "85.25%"),
    row_type = c("category", "category", "total")
  ))
})

test_that("one slice by year", {
  raw <- c("91.5%", "92%", "93.25%", "80%", "81.1%", "82%")
  expect_layout(
    "slice_by_year", pct, list(state_of_residence = rep(c("Georgia", "Alabama"), each = 3)),
    rep(paste0(2018:2020, "-01-01"), 2), rep(paste0(2018:2020, "-12-31"), 2),
    c(91.5, 92, 93.25, 80, 81.1, 82), raw
  )
})

test_that("two slices", {
  expect_layout(
    "two_slices", count,
    list(
      patient_legal_sex = rep(c("Female", "Male"), each = 3),
      state_of_residence = rep(c("Georgia", "Alabama", "Total"), 2)
    ),
    "2018-01-01", "2020-12-31", c(60, 20, 80, 50, 30, 80),
    c("60", "20", "80", "50", "30", "80"),
    row_type = rep(c("category", "category", "total"), 2)
  )
})

test_that("slice by year, turned", {
  value <- c(100, 40, 140, 3, 110, 41, 151, 4)
  expect_layout(
    "year_turned", count,
    list(county_of_residence = rep(c("MAPLE, GA", "CEDAR, AL", "Total", "None of the above"), 2)),
    rep(c("2018-01-01", "2019-01-01"), each = 4), rep(c("2018-12-31", "2019-12-31"), each = 4),
    value, as.character(value),
    row_type = rep(c("category", "category", "total", "none_of_above"), 2)
  )
})

test_that("slice by quarter, turned, fills the year down", {
  value <- c(90, 80, 91, 81, 92, 82)
  expect_layout(
    "quarter_turned", pct, list(county_of_residence = rep(c("MAPLE, GA", "CEDAR, AL"), 3)),
    rep(c("2025-01-01", "2025-04-01", "2026-01-01"), each = 2),
    rep(c("2025-03-31", "2025-06-30", "2026-03-31"), each = 2),
    value, paste0(value, "%")
  )
})

test_that("slice, single period, turned", {
  expect_layout(
    "single_turned", pct, list(county_of_residence = c("MAPLE, GA", "CEDAR, AL")),
    "2018-01-01", "2020-12-31", c(90.5, 80), c("90.5%", "80%")
  )
})

test_that("an extra year adds rows", {
  x <- read_test("extra_year")
  expect_identical(x$value, c(91.5, 92, 93.25, 94))
  expect_identical(x$period_end, as.Date(paste0(2018:2021, "-12-31")))
})

test_that("masked, zero and blank cells stay distinct", {
  x <- read_test("masked")
  expect_identical(x$value, c(100, NA, NA, 0))
  expect_identical(x$value_raw, c("100", "10 or fewer", "10 or fewer", "0"))
  expect_identical(x$masked, c(FALSE, TRUE, TRUE, FALSE))

  x <- read_test("blank_percent")
  expect_identical(x$value, c(90, NA, NA, 81))
  expect_identical(x$value_raw, c("90%", NA, NA, "81%"))
  expect_identical(x$masked, rep(FALSE, 4))
})

test_that("an unknown layout stops", {
  expect_error(read_test("unknown_layout"), class = "tidyslicer_unknown_layout")
})

header <- list(
  end = 9, measure = "Patients",
  date_start = as.Date("2020-01-01"), date_end = as.Date("2020-12-31")
)
table_of <- function(...) {
  rows <- list(...)
  cells <- do.call(rbind, lapply(seq_along(rows), function(i) {
    v <- rows[[i]]
    if (!length(v)) return(NULL)
    data.frame(row = 11 + i, col = seq_along(v), value = v)
  }))
  cells <- cells[!is.na(cells$value), ]
  cells$number <- suppressWarnings(as.numeric(cells$value))
  cells$type <- ifelse(is.na(cells$number), "string", "number")
  parse_table(cells, header, "x.xlsx")
}

test_that("tables that break a layout rule stop", {
  stops <- function(...) expect_error(table_of(...), class = "tidyslicer_unknown_layout")
  expect_identical(table_of(c(NA, "Patients"), "County", c("A", "1"))$value, 1)
  # The row label may word the measure differently from the header.
  x <- table_of(c("County", "A"), NULL, c("People", "1"))
  expect_identical(x$measure, "Patients")
  expect_identical(x$value, 1)

  stops(c(NA, "Patients"), "County")                                   # no data
  stops(c(NA, "Patients"), "County", c("A", "1"), c(NA, "2"))          # row with no label
  stops(c(NA, "Patients"), "County", c("A", "1"), NULL, c("B", "2"))   # blank row
  stops(c(NA, "Patients"), "County", c("A", "1", "2"))                 # value with no heading
  stops(c(NA, "Patients"), c("County", NA, "Sex"), c("A", "1"))        # gap in labels
  stops(c(NA, "Patients", "Visits"), "County", c("A", "1", "2"))       # two measures across
  stops(c(NA, "2019", "Total"), "County", c("A", "1", "2"))            # not all years
  stops(c(NA, "2019"), "Year", c("2019", "1"))                         # dates twice
  stops(c(NA, "Patients"), "Year", c("2019", "1"))                     # no slice
  stops(c("County", "A"), "Quarter", c("Jan 1 - Mar 31", "1"))         # quarters, no year
  stops(c("County", "A"), "Year", c("Spring 2019", "1"))               # not a period
  stops(c("County", "A"), "Year", c("Feb 1 - Feb 302019", "1"))        # not a date
  stops(c("County", "A"), NULL, c("Patients", "1"), c("Visits", "2"))  # two measures
  stops(c("County", "A"), NULL, c(NA, "1"))                            # row with no label
  stops(c("County", "A"), "County", c("B", "1"))                       # same slice twice
  stops(c(NA, "County", "A"), c("Year", "Quarter"), c(NA, "Jan 1 - Mar 31", "1")) # first year blank
  stops(c(NA, "County", "A"), c("Sex", "Age"), c("F", "5", "1"))       # three slices
  stops(c(NA, "County", "A"), c("Sex", "Year"), c("F", "2019", "1"), c(NA, "2020", "2")) # only years fill

  # Dates split by anything but year or quarter would get the wrong period.
  for (name in c("Month", "week", "Day", "Hour", "Minute")) {
    e <- stops(c(NA, "County", "A"), c("Year", name), c("2020", "Jan 1 - Jan 31", "1"))
    expect_match(conditionMessage(e), paste0("Row 13 splits dates by \"", name, "\""), fixed = TRUE)
    stops(c(NA, "Patients"), name, c("Jan 2020", "1"))
    e <- stops(c(name, "Jan 2020", "Feb 2020"), "County", c("A", "1", "2"))
    expect_match(conditionMessage(e), "Row 12 splits dates", fixed = TRUE)
  }
  x <- table_of(c("Day of Week", "Monday", "Tuesday"), "Month of Birth", c("January", "1", "2"))
  expect_identical(x$day_of_week, c("Monday", "Tuesday"))
  expect_identical(x$month_of_birth, c("January", "January"))

  # A date or a total is not a measure, across the top or down the side.
  not_measures <- c(
    "Jan 1 - Mar 31 2020", "Jan 1 \u2013 Dec 312020", "Jan - Mar 2020", "January", "Sept 2020",
    "Q1 2020", "2020-Q1", "1/1/2020 - 3/31/2020", "5/2020", "Total", "None of the above"
  )
  for (label in not_measures) {
    stops(c(NA, label), "County", c("A", "1"))
    stops(c("County", "A"), NULL, c(label, "1"))
  }
  stops(c("County", "A"), NULL, c("2020", "1"))
  measures <- c(
    "Total Charges", "Patients Seen in 2020", "30-Day Readmission Rate (%)",
    "Q1 Screening Rate (%)", "March of Dimes Score", "Percentage with Vaccine: Made-up (%)"
  )
  for (label in measures) {
    expect_identical(table_of(c(NA, label), "County", c("A", "1"))$value, 1)
    expect_identical(table_of(c("County", "A"), NULL, c(label, "1"))$value, 1)
  }
})

test_that("a row repeated inside one file stops and names both cells", {
  repeats <- function(...) expect_error(table_of(...), class = "tidyslicer_repeated_rows")
  e <- repeats(c("County", "A", "A"), "Year", c("2019", "1", "2"))
  expect_match(conditionMessage(e), "Cells B14 and C14 have the same", fixed = TRUE)
  repeats(c(NA, "Patients"), "County", c("A", "1"), c("B", "2"), c("A", "1"))
  repeats(c(NA, "Patients"), "County", c("A", "1"), c("Total", "2"), c("Total", "3"))
  repeats(c(NA, "Patients"), "County", c("None of the above", "1"), c("None of the above", "1"))
  expect_identical(table_of(c("County", "A", "B"), "Year", c("2019", "1", "1"), c("2020", "1", "1"))$value, rep(1, 4))
})

test_that("a blank year is filled only when another label follows it", {
  patients <- c(NA, NA, "Patients")
  x <- table_of(patients, c("Year", "County"), c("2019", "A", "1"), c(NA, "B", "2"), c("2020", "A", "3"))
  expect_identical(format(x$period_start, "%Y"), c("2019", "2019", "2020"))
  e <- expect_error(
    table_of(patients, c("County", "Year"), c("A", "2019", "1"), c("B", NA, "2")),
    class = "tidyslicer_unknown_layout"
  )
  expect_match(conditionMessage(e), "Cell B15 is blank", fixed = TRUE)
})

test_that("quarters can have a slice beside them", {
  x <- read_test("quarter_and_slice")
  expect_identical(x$county_of_residence, rep(c("MAPLE, GA", "CEDAR, AL", "Total"), 3))
  expect_identical(x$period_start, rep(as.Date(c("2025-01-01", "2025-04-01", "2026-01-01")), each = 3))
  expect_identical(x$period_end, rep(as.Date(c("2025-03-31", "2025-06-30", "2026-03-31")), each = 3))
  expect_identical(x$value, c(90, 80, 85, 91, NA, 86, 92, 82, 87))
  expect_identical(x$row_type, rep(c("category", "category", "total"), 3))
})

test_that("a blank quarter is filled only inside its own year", {
  stops <- function(...) conditionMessage(expect_error(table_of(...), class = "tidyslicer_unknown_layout"))
  top <- c(NA, NA, NA, "Patients")
  side <- c("Year", "Quarter", "County")
  q1 <- "Jan 1 - Mar 31"
  new_year <- stops(top, side, c("2025", q1, "A", "1"), c("2026", NA, "A", "2"), c(NA, NA, "B", "3"))
  expect_match(new_year, "Cell B15 is blank", fixed = TRUE)
  expect_match(stops(top, side, c("2025", NA, "A", "1"), c(NA, q1, "B", "2")), "Cell B14 is blank", fixed = TRUE)
  county_first <- stops(top, c("Year", "County", "Quarter"), c("2025", "A", q1, "1"), c(NA, "B", NA, "2"))
  expect_match(county_first, "Cell C15 is blank", fixed = TRUE)
  # A missing quarter label makes the same county appear twice.
  expect_error(
    table_of(top, side, c("2025", q1, "A", "1"), c(NA, NA, "A", "2")),
    class = "tidyslicer_repeated_rows"
  )
})

test_that("messages about labels say where to look and give one fix", {
  message_of <- function(...) conditionMessage(expect_error(table_of(...), class = "tidyslicer_error"))
  expect_match(message_of(c("County", "A"), "Year", c("2019", "1"), c("Spring", "2")), "Row 15 has a date label", fixed = TRUE)
  expect_match(
    message_of(c(NA, "County", "A"), c("Year", "Quarter"), c("2019", "Jan 1 - Mar 31", "1"), c("Total", "Jan 1 - Mar 31", "2")),
    "Row 15 has something other than a year", fixed = TRUE
  )
  expect_match(message_of(c("County", "A"), NULL, c("People", "1"), c("Visits", "2")), "Cell A13 is blank", fixed = TRUE)
  expect_match(message_of(c(NA, "County", "A"), c("Value", "Year"), c("B", "2019", "1")), "slice \"Value\"", fixed = TRUE)
  expect_match(message_of(c("A b", "x"), "A-b", c("y", "1")), "slice \"A b\"", fixed = TRUE)
  expect_match(message_of(c(NA, "People"), "***", c("y", "1")), "no English letters or numbers", fixed = TRUE)
  across <- message_of(c(NA, "2019", NA), c(NA, "Jan 1 - Mar 31", "Apr 1 - Jun 30"), "County", c("A", "1", "2"))
  expect_match(across, "quarters run across the top", fixed = TRUE)
  expect_no_match(across, "one measure and one or two slices", fixed = TRUE)
})

test_that("two slices down the side", {
  x <- table_of(c(NA, NA, "Patients"), c("Sex", "County"), c("F", "A", "1"), c("M", "A", "2"))
  expect_identical(x$sex, c("F", "M"))
  expect_identical(x$county, c("A", "A"))
  expect_identical(x$value, c(1, 2))
})

test_that("period labels accept any dash or spacing", {
  for (x in c("Jan 1 \u2013 Dec 312018", "Jan 1 - Dec 31 2018", "Jan 1\u2014Dec 31\n2018", "January 1 \u2212 December 31, 2018")) {
    expect_identical(parse_period(x), list(start = as.Date("2018-01-01"), end = as.Date("2018-12-31")))
  }
})

test_that("a blank year takes the nearest year above it", {
  expect_identical(
    fill_down(c("2025", NA, "2026", NA, NA)),
    c("2025", "2025", "2026", "2026", "2026")
  )
  expect_identical(fill_down(c(NA, "2025")), c(NA, "2025"))
})

test_that("cells are named as in Excel", {
  expect_identical(excel_cell_name(c(14, 1, 2), c(27, 702, 703)), c("AA14", "ZZ1", "AAA2"))
})

test_that("a total with a note beside it is still a total", {
  x <- read_test("total_note")
  expect_identical(unique(x$patient_race), c("White", "Asian", "None of the above", "Total"))
  expect_identical(sum(x$row_type == "total"), 2L)
  expect_identical(x$value[x$row_type == "total"], c(100, 90))
  expect_identical(sum(x$row_type == "category"), 4L)

  both <- read_test("total_note_top")
  expect_identical(unique(both$patient_race), c("White", "Asian", "Total"))
  expect_identical(unique(both$patient_legal_sex), c("Female", "Total"))
  expect_identical(both$value[both$row_type == "category"], c(60, 20))
})

test_that("a total that could cover several dates stops", {
  stops <- function(...) {
    e <- expect_error(table_of(...), class = "tidyslicer_unknown_layout")
    expect_match(conditionMessage(e), "a total with no date beside it", fixed = TRUE)
    conditionMessage(e)
  }
  by_year <- list(c(NA, NA, "Patients"), c("Year", "County"))
  by_quarter <- list(c(NA, NA, NA, "Patients"), c("Year", "Quarter", "County"))
  read_rows <- function(top, ..., reader = stops) do.call(reader, c(top, list(...)))

  message <- read_rows(by_year, c("2018", "A", "1"), c("2019", "A", "2"), c(NA, "Total", "3"))
  expect_match(message, "Row 16 has", fixed = TRUE)
  read_rows(
    by_quarter, c("2025", "Jan 1 - Mar 31", "A", "1"), c(NA, "Apr 1 - Jun 30", "A", "2"),
    c(NA, NA, "Total", "3")
  )
  # A total for each year, in a table of quarters
  read_rows(
    by_quarter, c("2025", "Jan 1 - Mar 31", "A", "1"), c(NA, "Oct 1 - Dec 31", "A", "2"),
    c(NA, NA, "Total", "3"), c("2026", "Jan 1 - Mar 31", "A", "4"),
    c(NA, "Oct 1 - Dec 31", "A", "5"), c(NA, NA, "Total", "9")
  )
})

test_that("a total belongs to its period if every period has one, or there is one period", {
  patients <- c(NA, NA, "Patients")
  x <- table_of(
    patients, c("Year", "County"), c("2018", "A", "1"), c(NA, "Total", "1"),
    c("2019", "A", "2"), c(NA, "Total", "2")
  )
  expect_identical(format(x$period_start, "%Y"), c("2018", "2018", "2019", "2019"))
  x <- table_of(patients, c("Year", "County"), c("2019", "A", "1"), c(NA, "B", "2"), c(NA, "Total", "3"))
  expect_identical(x$row_type, c("category", "category", "total"))
  # A total for one state is not a total for the period, so another year can lack it
  x <- table_of(
    c(NA, NA, NA, "Patients"), c("Year", "State", "Sex"), c("2018", "GA", "F", "1"),
    c("2019", "AL", "F", "2"), c(NA, "AL", "Total", "2")
  )
  expect_identical(x$row_type, c("category", "category", "total"))
})

test_that("a quarter is not filled in across another slice", {
  e <- expect_error(
    table_of(
      c(NA, NA, NA, NA, "Patients"), c("Year", "Sex", "Quarter", "County"),
      c("2025", "F", "Jan 1 - Mar 31", "A", "1"), c(NA, "M", NA, "A", "2")
    ), class = "tidyslicer_unknown_layout"
  )
  expect_match(conditionMessage(e), "is blank", fixed = TRUE)
})

test_that("a non-breaking space is a space", {
  x <- table_of(
    c(NA, "Patients"), "County", c("A", "10\u00a0or fewer"), c("None of\u00a0the above", "2"),
    c("Total\u00a0", "3")
  )
  expect_identical(x$row_type, c("category", "none_of_above", "total"))
  expect_identical(x$masked, c(TRUE, FALSE, FALSE))
})

test_that("the setups that the guide recommends can be read", {
  # Date Range in Row Slices, one slice in Column Slices
  x <- table_of(c("County", "A", "B"), "Year", c("2019", "1", "2"), c("2020", "3", "4"))
  expect_identical(x$value, c(1, 2, 3, 4))
  # Date Range and a slice in Row Slices, another slice in Column Slices
  x <- table_of(
    c(NA, NA, "Sex", "F", "M"), c("Year", "Quarter", "County"),
    c("2019", "Jan 1 - Mar 31", "A", "1", "2"), c(NA, NA, "B", "3", "4"),
    c(NA, "Apr 1 - Jun 30", "A", "5", "6"), c(NA, NA, "B", "7", "8")
  )
  expect_identical(x$value, as.numeric(1:8))
  expect_identical(x$county, rep(c("A", "A", "B", "B"), 2))
  expect_identical(x$sex, rep(c("F", "M"), 4))
  expect_identical(format(x$period_start, "%m"), rep(c("01", "04"), each = 4))
})

test_that("the setups that the guide warns about stop", {
  stops <- function(...) expect_error(table_of(...), class = "tidyslicer_unknown_layout")
  stops(c(NA, NA, "Patients"), c("County", "Sex"), c("A", "F", "1"), c(NA, "M", "2"))
  stops(c(NA, "2019", NA), c("County", "Jan 1 - Mar 31", "Apr 1 - Jun 30"), c("A", "1", "2"))
})

test_that("a slice whose labels are written once gets advice that works", {
  message_of <- function(...) {
    conditionMessage(expect_error(table_of(...), class = "tidyslicer_unknown_layout"))
  }
  move_county <- "move \"County\" from Row Slices to Column Slices"
  two_slices <- message_of(c(NA, NA, "Patients"), c("County", "Sex"), c("A", "F", "1"), c(NA, "M", "2"))
  expect_match(two_slices, "Cell A15 is blank", fixed = TRUE)
  expect_match(two_slices, move_county, fixed = TRUE)
  expect_lt(nchar(two_slices), max_characters)
  dates_last <- message_of(c(NA, NA, "Patients"), c("County", "Year"), c("A", "2020", "1"), c(NA, "2021", "2"))
  expect_match(dates_last, move_county, fixed = TRUE)

  # The same tables after following the advice
  expect_identical(table_of(c("County", "A"), "Sex", c("F", "1"), c("M", "2"))$value, c(1, 2))
  expect_identical(table_of(c("County", "A"), "Year", c("2020", "1"), c("2021", "2"))$value, c(1, 2))

  # Other blanks have another cause
  last_label <- message_of(c(NA, NA, "Patients"), c("County", "Sex"), c("A", "F", "1"), c("B", NA, "2"))
  first_row <- message_of(c(NA, NA, "Patients"), c("County", "Sex"), c(NA, "F", "1"), c("B", "M", "2"))
  for (text in c(last_label, first_row)) expect_no_match(text, "Column Slices", fixed = TRUE)
})
