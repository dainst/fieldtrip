#' Get Info on Field Desktop
#'
#' Access Field Desktops 'info' endpoint.
#'
#' @returns A list that contains the response of Field Desktop "info" endpoint.
#' This holds:
#' - `version` : The version of Field Desktop currently running.
#' - `projects` : A list of available projects in Field Desktop.
#' - `activeProject` : The identifier of the project which is currently
#' opened in Field Desktop.
#' - `user` : The name set as user name in Field Desktop. Modifications
#' are tracked under this name.
#'
#' @export
#'
#' @examples
#' \dontrun{
#' info <- get_info()
#' }
get_info <- function() {
  pwd <- field_password()
  client <- make_field_client(pwd = pwd)

  response <- client$get(path = "info")
  tmp <- handle_field_response(response, quietly = TRUE)

  return(tmp)
}
