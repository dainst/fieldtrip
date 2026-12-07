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

#' Ping Field, Stop and Unset password if not running
#'
#' @param client A crul::HttpClient
#'
#' @returns Nothing
#' @keywords internal
#'
#' @examples
#' \dontrun{
#' pwd <- field_password()
#' client <- crul::HttpClient$new(url = "http://localhost:3000",
#'                                auth = crul::auth("R", pwd = pwd))
#' ping_field(client)
#' }
ping_field <- function(client) {
  info <- client$get(path = "info")
  info_msg <- jsonlite::fromJSON(info$parse(encoding = "UTF-8"))
  if (info$status_code == 401) {
    # TODO this was a nice convenience idea but is also slightly
    # unintuitive, no?
    Sys.unsetenv("FIELD_PASSWORD")
  }
  if (info$status_code != 200) {
    stop(info_msg$reason)
  }
}

#' New crul::HttpClient with Settings for Field Desktop
#'
#' @param pwd see [field_password()]
#'
#' @returns crul::HttpClient
#' @keywords internal
#'
#' @examples
#' \dontrun{
#' make_field_client("hallo")
#' }
make_field_client <- function(pwd) {
  crul::HttpClient$new(
    url = "http://localhost:3000",
    auth = crul::auth("R", pwd = pwd),
    headers = list(`Content-Type` = "application/json",
                   Accept = "application/json")
  )
}

#' Stops and displays errors returned by field
#'
#' @param response HttpResponse
#' @param quietly logical: should the response message be suppressed?
#'
#' @returns Response-msg as list
#' @keywords internal
handle_field_response <- function(response, quietly = FALSE) {
  # TODO Should also handle success responses and give them as msg, esp.
  # when used in post_csv()!

  stopifnot(is.logical(quietly))

  if (response$status_code != 200) {
    msg <- jsonlite::fromJSON(response$parse(encoding = "UTF-8"))
    if ("error" %in% names(msg)) {
      stop(msg$error)
    } else (
      stop(msg)
    )
  }
  if (grepl("application/json", response$response_headers$`content-type`)) {
    msg <- jsonlite::fromJSON(response$parse(encoding = "UTF-8"))
    if (isFALSE(quietly)) {
      message(paste(names(msg), ": ", msg, "\n"))
    }
    return(msg)
  } else {
    return(list(response = NA))
  }
}


#' Format R boolean to TypeScript/JavaScript notation
#'
#' @param bool R-boolean to be formatted to TS/JS
#'
#' @returns a character vector
#' @keywords internal
r_boolean_to_ts <- function(bool) {
  stopifnot(is.logical(bool))
  bool <- ifelse(is.na(bool), "false", bool)
  bool <- ifelse(bool == TRUE, "true", bool)
  bool <- ifelse(bool == FALSE, "false", bool)

  return(bool)
}
