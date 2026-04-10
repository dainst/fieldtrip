#' Get and/or set password from local env
#'
#' @returns chr
#' @keywords internal
#'
#' @examples
#' \dontrun{
#' Sys.setenv("FIELD_PASSWORD" = "1234")
#' pwd <- field_password()
#' }
field_password <- function() {
  pwd <- Sys.getenv("FIELD_PASSWORD")
  if (pwd == "" || !is.character(pwd)) {
    # is pwd ever NA? without using unset = NA?
    pwd <- readline("Enter local synchronisation password from Field Desktop: ")
    Sys.setenv("FIELD_PASSWORD" = pwd)
  }
  return(pwd)
}
