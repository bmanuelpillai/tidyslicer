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

advice_layout <- paste0(
  "\nTo fix it, export the table again with one measure and one or two slices. ",
  "To see which layouts work, type ?read_slicer in the R console."
)

stop_no_column <- function(column, data) {
  stop(
    "Your table has no column named ", paste(column, collapse = ", "), ".\n",
    "To fix it, check the spelling. Its columns are: ",
    paste(names(data), collapse = ", "), ".", call. = FALSE
  )
}
