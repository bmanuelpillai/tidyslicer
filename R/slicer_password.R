#' Get the saved Slicer Dicer password
#'
#' Gets the password that you saved as `SLICER_PASSWORD`. Save it once and
#' [read_slicer()] will find it each time.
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
#' Avoid typing the password into a script or printing it, where others could see
#' it.
#'
#' @return The password, as text. It is not shown in the console, so that others do
#'   not see it by accident.
#' @export
#' @examples
#' # Gets your password if you have saved one
#' if (nzchar(Sys.getenv("SLICER_PASSWORD"))) {
#'   password <- slicer_password()
#' }
slicer_password <- function() {
  password <- Sys.getenv("SLICER_PASSWORD")
  if (!nzchar(password)) {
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
  invisible(password)
}
