#' Get the saved Slicer Dicer password
#'
#' Gets the password that you saved as `SLICER_PASSWORD`, and any others that you saved
#' with a number. Save them once and [read_slicer()] will find them each time.
#'
#' @section Saving your password:
#' 1. In the R console, type `usethis::edit_r_environ()` and press Enter. This opens
#'    a settings file called `.Renviron`. If R says there is no package called
#'    'usethis', type `install.packages("usethis")` first.
#' 2. Add this line, with your own password after the equals sign:
#'    `SLICER_PASSWORD=your_password`
#' 3. Save the file and restart R. In RStudio, choose Session > Restart R.
#'
#' If your project folder has its own `.Renviron` file, R reads only that one, so add
#' the line there too. Do not share or upload a file that holds your password.
#'
#' @section Saving more than one password:
#' If some of your exports have a different password, add a line for each one to the same
#' file, with a number at the end of the name:
#'
#' `SLICER_PASSWORD=your_password`
#'
#' `SLICER_PASSWORD_2=your_password`
#'
#' `SLICER_PASSWORD_3=your_password`
#'
#' Then restart R. [read_slicer()] tries each password on each file, so one folder can
#' hold files with different passwords.
#'
#' @section Keeping it private:
#' Avoid typing the password into a script or printing it, where others could see
#' it.
#'
#' @return The password, as text. If you saved more than one, all of them, in the order of
#'   their numbers. They are not shown in the console, so that others do not see them by
#'   accident.
#' @export
#' @examples
#' # Gets your password if you have saved one
#' if (nzchar(Sys.getenv("SLICER_PASSWORD"))) {
#'   password <- slicer_password()
#' }
slicer_password <- function() {
  passwords <- find_saved_passwords()
  if (!length(passwords)) {
    abort(
      "tidyslicer_no_password",
      "tidyslicer could not find your saved password. To save it:\n",
      "1. Type usethis::edit_r_environ() in the R console and press Enter. This opens a ",
      "settings file. If R says there is no package called 'usethis', type ",
      "install.packages(\"usethis\") first.\n",
      "2. Add this line, with your own password after the equals sign: ",
      "SLICER_PASSWORD=your_password\n",
      "3. Save the file and restart R. In RStudio, choose Session > Restart R.\n",
      "If it still does not work, type ?slicer_password in the R console for help."
    )
  }
  invisible(passwords)
}

find_saved_passwords <- function() {
  settings <- Sys.getenv()
  is_password <- grepl("^SLICER_PASSWORD(_[0-9]+)?$", names(settings)) & nzchar(settings)
  names <- names(settings)[is_password]
  # Shorter names come first, so that 10 follows 9
  unname(unclass(settings)[names[order(nchar(names), names)]])
}
