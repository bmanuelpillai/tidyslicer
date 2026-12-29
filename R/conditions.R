# Each message says what went wrong and how to fix it, so that users can solve the
# problem without reading the code. R cuts messages off at 1,000 characters.
#
# Plain conditions with no call or backtrace, because either could show a
# password that was typed into the call
abort <- function(class, ...) {
  stop(structure(
    class = c(class, "tidyslicer_error", "error", "condition"),
    list(message = paste0(...), call = NULL)
  ))
}

# R adds "Error: " to the front of a message, which also counts
max_characters <- 1000 - nchar("Error: ") - 1

advice_layout <- paste0(
  "\nTo fix it, export the table again with one measure and one or two slices. ",
  "To see which layouts work, type ?read_slicer in the R console."
)

advice_dates_down <- paste0(
  "\nTo fix it, put the dates down the side in Slicer Dicer, not across the top, and ",
  "export the file again. To see which layouts work, type ?read_slicer in the R console."
)

advice_unchanged <- paste0(
  "\nTo fix it, export the file again, and do not change it in Excel."
)

advice_check_row <- paste0(
  "\nTo fix it, open the file in Excel and look at this row. If someone changed it, ",
  "export the file again. To see which layouts work, type ?read_slicer in the R console."
)

advice_name_column <- paste0(
  "name the column to use, inside quotes, such as column = \"state_of_residence\""
)

stop_no_column <- function(column, data, advice = "check the spelling") {
  if (!is.data.frame(data)) {
    stop(
      "This needs a table from read_slicer(), not the name of a file or folder.\n",
      "To fix it, read the exports first, such as counts <- read_slicer(\"my_exports\"). ",
      "Then use counts, without quotes.", call. = FALSE
    )
  }
  stop(
    "Your table has no column named ", shorten_list(column), ".\n",
    "To fix it, ", advice, ". Its columns are: ",
    shorten_list(names(data), max_items = Inf, room = 600), ".", call. = FALSE
  )
}

# A long list would push the advice out of view.
shorten_list <- function(x, max_items = 5, room = 200) {
  shown <- utils::head(keep_what_fits(x, room), max_items)
  text <- paste(shown, collapse = ", ")
  n_hidden <- length(x) - length(shown)
  if (n_hidden > 0) text <- paste0(text, " and ", n_hidden, " more")
  text
}

keep_what_fits <- function(x, room) {
  n_fit <- sum(cumsum(nchar(x) + 2) <= room)
  utils::head(x, max(1, n_fit))
}
