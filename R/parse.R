masked_text <- "10 or fewer"

fixed_columns <- c(
  "source_file", "measure", "period_start", "period_end", "value",
  "value_raw", "masked", "row_type"
)

parse_header <- function(cells) {
  export_date_rows <- find_label_rows(cells, "Date of Export")
  if (!length(export_date_rows)) not_an_export("Date of Export")
  end <- export_date_rows[1]

  range <- read_required(cells, "Session Date Range", end)
  dates <- find_dates(range)
  if (!length(dates)) {
    abort(
      "tidyslicer_unknown_layout", "The Session Date Range at the top of the file has no dates. ",
      "This can happen when the dates in Slicer Dicer are set to All Time.\nTo fix it, open the ",
      "Dates panel in Slicer Dicer, choose a Start Date and an End Date, and export the file again."
    )
  }
  if (length(dates) != 2 || anyNA(dates) || dates[1] > dates[2]) {
    bad_file("The Session Date Range at the top of the file is not a start and an end date.")
  }

  session_title <- read_one(cells, "Session Title", end)
  list(
    end = end,
    session_title = session_title,
    session_id = read_one(cells, "Session ID", end),
    data_model = read_one(cells, "Data Model", end),
    population_base = read_one(cells, "Population Base", end),
    filters = read_beside(cells, "Population Criteria Filters", end),
    date_start = dates[1],
    date_end = dates[2],
    date_basis = find_date_basis(range),
    measure = name_measure(read_required(cells, "Measure", end), session_title),
    export_user = read_one(cells, "Export User", end),
    export_date = find_dates(read_one(cells, "Date of Export", end))[1]
  )
}

# Averages, medians and the like can be stored as whole numbers, which look like counts, and only
# the title says what they are, such as "Median Patient Age" or "Patient Age Variance". The word
# must be beside the measure, because the title also names the slices, and a slice can be a
# percentile.
name_measure <- function(measure, session_title) {
  title <- squish(session_title)
  start <- regexpr(tolower(squish(measure)), tolower(title), fixed = TRUE)
  if (is.na(start) || start < 1) return(measure)
  before <- substr(title, 1, start - 1)
  if (is_calculation(before)) return(paste(trimws(before), measure))
  after <- substring(title, start + nchar(squish(measure)))
  word_after <- regexpr("^ (deviation|variance)\\b", after, ignore.case = TRUE, perl = TRUE)
  paste0(measure, regmatches(after, word_after))
}

# "Number of Patients at Maximum Dose" is still a count
is_calculation <- function(measure) {
  words <- "average|median|maximum|max|minimum|min|deviation|variance|percentile"
  before_count <- sub("\\bnumber of .*", "", tolower(measure), perl = TRUE)
  grepl(paste0("\\b(", words, ")\\b"), before_count, perl = TRUE)
}

find_label_rows <- function(cells, label) {
  column_a <- cells[cells$col == 1, ]
  matches <- startsWith(tolower(trimws(column_a$value)), tolower(label))
  column_a$row[matches]
}

read_beside <- function(cells, label, end) {
  label_rows <- find_label_rows(cells, label)
  header_rows <- label_rows[label_rows <= end]
  found <- cells[cells$row %in% header_rows & cells$col > 1, ]
  in_order <- found[order(found$row, found$col), ]
  trimws(in_order$value)
}

read_one <- function(cells, label, end) {
  values <- read_beside(cells, label, end)
  if (length(values) > 1) bad_file("The top of the file has more than one ", label, ".")
  if (!length(values)) return(NA_character_)
  values
}

read_required <- function(cells, label, end) {
  value <- read_one(cells, label, end)
  if (is.na(value)) not_an_export(label)
  value
}

find_dates <- function(x) {
  found <- regmatches(x, gregexpr("[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}", x))[[1]]
  as.Date(found, format = "%m/%d/%Y")
}

find_date_basis <- function(range) {
  if (!grepl("\\(.+\\)", range)) return(NA_character_)
  sub(".*\\((.+)\\).*", "\\1", range)
}

parse_table <- function(cells, header, source_file) {
  grid <- make_grid(cells[cells$row > header$end, ])
  text <- remove_total_note(grid$text)
  top_row <- grid$top_row
  n_labels <- count_label_columns(text, top_row)
  label_cols <- seq_len(n_labels)

  top_name <- text[1, n_labels]
  side_names <- text[2, label_cols]
  check_date_names(top_name, top_row)
  check_date_names(side_names, top_row + 1)

  headings <- text[1, -label_cols]
  top_kind <- find_top_kind(top_name, headings, top_row)

  unfilled_side <- text[-(1:2), label_cols, drop = FALSE]
  side <- read_side(unfilled_side, side_names, top_name, top_kind, top_row)

  value_cells <- list_value_cells(n_rows = nrow(side), n_columns = length(headings))
  slices <- name_slices(read_slices(side, side_names, headings, top_name, value_cells))
  period <- read_period(side, side_names, headings, top_kind, value_cells, header, top_row)

  position <- cbind(value_cells$row + 2, value_cells$column + n_labels)
  excel_row <- position[, 1] + top_row - 1
  excel_col <- position[, 2]
  values <- parse_values(
    raw = grid$raw[position],
    type = grid$type[position],
    number = grid$number[position],
    row = excel_row,
    col = excel_col
  )

  table <- tibble::as_tibble(c(
    list(source_file = source_file, measure = header$measure),
    slices,
    list(period_start = period$start, period_end = period$end),
    values,
    list(row_type = find_row_type(slices))
  ))
  check_no_repeated_rows(table, excel_row, excel_col)
  table
}

# When some rows are not displayed, Slicer Dicer writes "Total: Total includes all data,
# including data from rows not currently displayed." Left alone, it would count as a category.
remove_total_note <- function(text) {
  text[is_total_note(text)] <- "Total"
  text
}

is_total_note <- function(text) startsWith(text, "Total: Total includes") %in% TRUE

make_grid <- function(cells) {
  if (!nrow(cells)) bad_file("There is no table below the details at the top of the file.")
  top_row <- min(cells$row)
  n_row <- max(cells$row) - top_row + 1
  n_col <- max(cells$col)
  if (n_row < 3) bad_layout("The table has no rows of data.")

  position <- cbind(cells$row - top_row + 1, cells$col)
  list(
    top_row = top_row,
    text = fill_grid(squish(cells$value), position, n_row, n_col),
    raw = fill_grid(cells$value, position, n_row, n_col),
    type = fill_grid(cells$type, position, n_row, n_col),
    number = fill_grid(cells$number, position, n_row, n_col)
  )
}

fill_grid <- function(values, position, n_row, n_col) {
  grid <- matrix(NA, n_row, n_col)
  grid[position] <- values
  grid
}

# When the measure is the only row, the second row is blank, but there is still one
# column of labels.
count_label_columns <- function(text, top_row) {
  named <- which(!is.na(text[2, ]))
  n_labels <- max(1, length(named))
  if (length(named) && !identical(named, seq_len(n_labels))) {
    abort(
      "tidyslicer_unknown_layout", "Row ", top_row + 1, " has a blank cell where a name ",
      "such as \"County of Residence\" should be. This happens when quarters run across ",
      "the top.", advice_dates_down
    )
  }
  if (ncol(text) <= n_labels) {
    abort(
      "tidyslicer_unknown_layout", "The table has no columns of values. This can happen ",
      "when quarters run across the top.", advice_dates_down
    )
  }
  before_top_name <- text[1, seq_len(n_labels - 1)]
  if (any(!is.na(before_top_name))) {
    bad_layout("Row ", top_row, " has text in a cell that should be blank.")
  }
  n_labels
}

# Slicer Dicer can also split dates into these. Only a whole name counts, so that
# slices such as "Month of Birth" still work.
check_date_names <- function(names, row) {
  unsupported <- names[tolower(names) %in% c("month", "week", "day", "hour", "minute")]
  if (!length(unsupported)) return(invisible())
  abort(
    "tidyslicer_unknown_layout", "Row ", row, " splits dates by \"", unsupported[1],
    "\", which tidyslicer cannot read.\nTo fix it, change the date slice in Slicer ",
    "Dicer to Year or Quarter, put it down the side, and export the file again. To see ",
    "which layouts work, type ?read_slicer in the R console."
  )
}

# A single heading need not match the header's Measure, because some real exports
# word the two differently.
find_top_kind <- function(top_name, headings, top_row) {
  if (anyNA(headings)) bad_layout("Row ", top_row, " has a column with no heading.")
  if (!is.na(top_name)) {
    if (is_date_name(top_name)) {
      abort(
        "tidyslicer_unknown_layout", "Row ", top_row, " has dates under the name \"",
        top_name, "\".", advice_dates_down
      )
    }
    return("slice")
  }
  if (all(grepl("^(19|20)[0-9]{2}$", headings))) return("years")
  if (length(headings) == 1) {
    check_measure_label(headings, top_row)
    return("measure")
  }
  bad_layout(
    "Row ", top_row, " has several column headings, and they are not all years. This ",
    "happens when a table has more than one measure."
  )
}

read_side <- function(side, side_names, top_name, top_kind, top_row) {
  if (all(is.na(side_names))) {
    check_unnamed_side(side, top_row)
    return(side)
  }
  check_no_repeated_names(side_names, top_name)
  unfilled_side <- side
  side <- fill_dates(side, side_names)
  check_no_blank_labels(side, side_names, top_row)
  check_total_dates(unfilled_side, side, side_names, top_row)
  check_side_dates(side_names, top_kind)
  side
}

# As across the top, the label need not match the header's Measure. One unnamed
# row can only be the measure.
check_unnamed_side <- function(side, top_row) {
  if (nrow(side) != 1 || is.na(side[1, 1])) {
    bad_layout(
      "Cell ", excel_cell_name(top_row + 1, 1), " is blank, but should have a name for the ",
      "labels below it, such as \"County of Residence\"."
    )
  }
  check_measure_label(side[1, 1], top_row + 2)
}

# Any wording is accepted for the measure, but a date or a total is not a measure.
# Reading one as a measure would give the values the wrong dates or lose the label.
check_measure_label <- function(label, row) {
  if (is_period(label)) {
    abort(
      "tidyslicer_unknown_layout", "Row ", row, " has a date or number where the name ",
      "of the measure should be.\nTo fix it, put Year or Quarter down the side in Slicer Dicer, ",
      "or remove the dates, and export the file again. To see which layouts work, type ",
      "?read_slicer in the R console."
    )
  }
  if (tolower(label) %in% c("total", "none of the above")) {
    bad_layout("Row ", row, " has \"", label, "\" where the name of the measure should be.")
  }
}

is_period <- function(label) {
  months <- paste(tolower(c(month.name, month.abb, "sept")), collapse = "|")
  month_or_quarter <- paste0("\\b(", months, "|q[1-4])(?![a-z])")
  not_a_letter <- "\\P{L}"
  date_parts <- paste0(month_or_quarter, "|", not_a_letter)
  other_words <- gsub(date_parts, "", tolower(label), perl = TRUE)
  !nzchar(other_words)
}

check_no_repeated_names <- function(side_names, top_name) {
  names <- c(side_names, top_name)
  if (anyDuplicated(tolower(names[!is.na(names)]))) {
    bad_layout("The table uses the same slice twice.")
  }
}

# When another label follows the year or quarter, exports write it only on the first of
# its rows. A blank date after a label such as a county could be any date.
fill_dates <- function(side, side_names) {
  year_col <- which(tolower(side_names) == "year")
  quarter_col <- which(tolower(side_names) == "quarter")
  if (!length(year_col) || year_col == ncol(side)) return(side)
  is_new_year <- !is.na(side[, year_col])
  side[, year_col] <- fill_down(side[, year_col])
  if (length(quarter_col) && quarter_col == year_col + 1 && quarter_col < ncol(side)) {
    # A new year needs its own quarter, not the last one of the year before
    lacks_quarter <- is_new_year & is.na(side[, quarter_col])
    side[, quarter_col] <- fill_down(side[, quarter_col])
    side[lacks_quarter, quarter_col] <- NA
  }
  side
}

fill_down <- function(x) {
  for (i in seq_along(x)[-1]) {
    if (is.na(x[i])) x[i] <- x[i - 1]
  }
  x
}

check_no_blank_labels <- function(side, side_names, top_row) {
  blanks <- which(is.na(side), arr.ind = TRUE)
  if (!nrow(blanks)) return(invisible())
  row <- blanks[1, 1]
  col <- blanks[1, 2]
  cell <- excel_cell_name(top_row + 1 + row, col)
  is_written_once <- row > 1 && col < ncol(side) && !is_date_name(side_names[col])
  if (!is_written_once) bad_file("Cell ", cell, " is blank, but should have a label.")
  abort(
    "tidyslicer_unknown_layout", "Cell ", cell, " is blank, but should have a label. This ",
    "happens when Row Slices has another slice after \"", side_names[col], "\", because Slicer ",
    "Dicer then writes each of its labels only once.\nTo fix it, open Visual Options in Slicer ",
    "Dicer and move \"", side_names[col], "\" from Row Slices to Column Slices. If you split the ",
    "dates, put Date Range first in Row Slices. Then export the file again. To see which layouts ",
    "work, type ?read_slicer in the R console."
  )
}

# A total with a blank date belongs to the period above it only if every period has a total.
# Otherwise it could be a total for several periods.
check_total_dates <- function(unfilled_side, side, side_names, top_row) {
  is_date <- is_date_name(side_names)
  if (!any(is_date) || all(is_date)) return(invisible())
  is_total <- rowSums(side[, !is_date, drop = FALSE] != "Total") == 0
  has_blank_date <- rowSums(is.na(unfilled_side[, is_date, drop = FALSE])) > 0
  period <- make_key(as.data.frame(side[, is_date, drop = FALSE]))
  if (!any(is_total & has_blank_date) || all(period %in% period[is_total])) return(invisible())
  abort(
    "tidyslicer_unknown_layout", "Row ", top_row + 1 + which(is_total & has_blank_date)[1],
    " has a total with no date beside it, and some of the other dates have no total. It could ",
    "be a total for several dates, so tidyslicer cannot tell which dates it covers.\nTo fix ",
    "it, export each year or quarter as its own file, and put the files in one folder."
  )
}

check_side_dates <- function(side_names, top_kind) {
  has_year <- "year" %in% tolower(side_names)
  has_quarter <- "quarter" %in% tolower(side_names)
  if (has_quarter && !has_year) {
    abort(
      "tidyslicer_unknown_layout", "The table has quarters but no years.\nTo fix it, add ",
      "Year beside Quarter in Slicer Dicer and export the file again."
    )
  }
  if (has_year && top_kind == "years") {
    abort(
      "tidyslicer_unknown_layout", "The table has dates both across the top and down ",
      "the side.", advice_dates_down
    )
  }
}

list_value_cells <- function(n_rows, n_columns) {
  data.frame(
    row = rep(seq_len(n_rows), each = n_columns),
    column = rep(seq_len(n_columns), times = n_rows)
  )
}

read_slices <- function(side, side_names, headings, top_name, value_cells) {
  slices <- list()
  for (col in which(!is.na(side_names) & !is_date_name(side_names))) {
    slices[[side_names[col]]] <- side[value_cells$row, col]
  }
  if (!is.na(top_name)) slices[[top_name]] <- headings[value_cells$column]
  slices
}

name_slices <- function(slices) {
  if (!length(slices) || length(slices) > 2) {
    bad_layout("The table has ", length(slices), " slices, but tidyslicer reads one or two.")
  }
  column_names <- snake_case(names(slices))
  check_column_names(column_names, names(slices))
  names(slices) <- column_names
  slices
}

check_column_names <- function(column_names, slice_names) {
  advice <- "\nTo fix it, use a different slice in Slicer Dicer and export the file again."
  unnamed <- which(!nzchar(column_names))
  if (length(unnamed)) {
    abort(
      "tidyslicer_unknown_layout", "The slice \"", slice_names[unnamed[1]], "\" has no ",
      "English letters or numbers, so tidyslicer cannot name a column after it.", advice
    )
  }
  taken <- which(duplicated(c(fixed_columns, column_names))) - length(fixed_columns)
  if (length(taken)) {
    abort(
      "tidyslicer_unknown_layout", "The slice \"", slice_names[taken[1]], "\" cannot be ",
      "used, because the finished table already has a column named ", column_names[taken[1]],
      ".", advice
    )
  }
}

# "Total" comes last, so it wins when a row has both.
find_row_type <- function(slices) {
  row_type <- rep("category", length(slices[[1]]))
  for (slice in slices) row_type[slice == "None of the above"] <- "none_of_above"
  for (slice in slices) row_type[slice == "Total"] <- "total"
  row_type
}

read_period <- function(side, side_names, headings, top_kind, value_cells, header, top_row) {
  if (top_kind == "years") {
    return(parse_period(full_year(headings[value_cells$column])))
  }
  if ("year" %in% tolower(side_names)) {
    row_labels <- join_period_labels(side, side_names, top_row)
    return(parse_period(row_labels[value_cells$row], row = top_row + 1 + value_cells$row))
  }
  # A table with no dates is assumed to cover the whole Session Date Range.
  list(start = header$date_start, end = header$date_end)
}

join_period_labels <- function(side, side_names, top_row) {
  year <- side[, tolower(side_names) == "year"]
  is_year_only <- grepl("^[0-9]{4}$", year)
  if ("quarter" %in% tolower(side_names)) {
    if (!all(is_year_only)) {
      abort(
        "tidyslicer_unknown_layout", "Row ", top_row + 1 + which(!is_year_only)[1],
        " has something other than a year in the Year column.", advice_check_row
      )
    }
    return(paste(side[, tolower(side_names) == "quarter"], year))
  }
  ifelse(is_year_only, full_year(year), year)
}

full_year <- function(year) paste("Jan 1 Dec 31", year)

# Some exports run the day and year together, as in "Jan 1 - Dec 312018", so the
# last four digits are taken as the year.
parse_period <- function(label, row) {
  clean <- trimws(gsub("[^A-Za-z0-9]+", " ", label))
  pattern <- "^([A-Za-z]{3,}) ?([0-9]{1,2}) ([A-Za-z]{3,}) ?([0-9]{1,2}) ?([0-9]{4})$"
  is_known <- grepl(pattern, clean)
  if (!all(is_known)) bad_period(row[!is_known])

  start_month <- sub(pattern, "\\1", clean)
  start_day <- sub(pattern, "\\2", clean)
  end_month <- sub(pattern, "\\3", clean)
  end_day <- sub(pattern, "\\4", clean)
  year <- sub(pattern, "\\5", clean)

  start <- make_date(year, start_month, start_day)
  end <- make_date(year, end_month, end_day)
  is_valid <- !is.na(start) & !is.na(end) & start <= end
  if (!all(is_valid)) bad_period(row[!is_valid])
  list(start = start, end = end)
}

# Month names are matched here because as.Date() depends on the computer's language.
make_date <- function(year, month_name, day) {
  month <- match(tolower(substr(month_name, 1, 3)), tolower(month.abb))
  as.Date(paste(year, month, day, sep = "-"), format = "%Y-%m-%d")
}

parse_values <- function(raw, type, number, row, col) {
  text <- squish(raw)
  is_blank <- is.na(raw)
  is_number <- !is_blank & type == "number"
  is_percent <- !is_blank & type == "string" & grepl("^[0-9]+([.][0-9]+)?%$", text)
  is_masked <- !is_blank & type == "string" & text == masked_text

  is_known <- is_blank | is_number | is_percent | is_masked
  if (!all(is_known)) bad_cells(row[!is_known], col[!is_known])

  value <- number
  value[is_percent] <- as.numeric(sub("%", "", text[is_percent], fixed = TRUE))
  list(value = value, value_raw = raw, masked = is_masked)
}

check_no_repeated_rows <- function(table, row, col) {
  key <- make_row_key(table)
  repeated <- anyDuplicated(key)
  if (!repeated) return(invisible())
  pair <- c(match(key[repeated], key), repeated)
  abort(
    "tidyslicer_repeated_rows", "Cells ",
    paste(excel_cell_name(row[pair], col[pair]), collapse = " and "),
    " have the same measure, slices and dates, so tidyslicer cannot tell which one is ",
    "right.\nTo fix it, open the file in Excel and look for a row or column that appears ",
    "twice, or a missing year. If someone changed the file, export it again."
  )
}

# Not every computer counts a non-breaking space, "\u00a0", as a space
squish <- function(x) trimws(gsub("[[:space:]]+", " ", gsub("\u00a0", " ", x, fixed = TRUE)))

is_date_name <- function(x) tolower(x) %in% c("year", "quarter")

snake_case <- function(x) {
  underscored <- gsub("[^a-z0-9]+", "_", tolower(x))
  gsub("^_|_$", "", underscored)
}

excel_cell_name <- function(row, col) paste0(vapply(col, column_letters, ""), row)

column_letters <- function(n) {
  letters <- ""
  while (n > 0) {
    letters <- paste0(LETTERS[(n - 1) %% 26 + 1], letters)
    n <- (n - 1) %/% 26
  }
  letters
}

bad_layout <- function(...) abort("tidyslicer_unknown_layout", ..., advice_layout)

bad_file <- function(...) abort("tidyslicer_unknown_layout", ..., advice_unchanged)

bad_period <- function(row) {
  abort(
    "tidyslicer_unknown_layout", "Row ", row[1], " has a date label that could not be ",
    "read. It should look like \"Jan 1 - Dec 31 2024\".", advice_check_row
  )
}

not_an_export <- function(label) {
  abort(
    "tidyslicer_not_an_export", "This does not look like a Slicer Dicer export: there is ",
    "no \"", label, "\" at the top.\nTo fix it, check that this is the right file. If it ",
    "is, export it again and do not change it in Excel."
  )
}

# The contents are left out because they could be real data, and users may paste
# this message into a chat.
bad_cells <- function(row, col) {
  n <- length(row)
  abort(
    "tidyslicer_bad_cell", n, ngettext(n, " cell is", " cells are"), " not a number, a percentage, \"",
    masked_text, "\" or blank: ", shorten_list(excel_cell_name(row, col)),
    "\nTo fix it, open the file in Excel and look at ", ngettext(n, "this cell", "these cells"),
    ". If someone changed ", ngettext(n, "it", "them"), ", export the file again."
  )
}
