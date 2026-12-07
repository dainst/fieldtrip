#' Import Geodata from Field Desktop to R
#'
#' Import geodata from the currently opened project database.
#' The functionality corresponds to that of the export tool in Field Desktop
#' that can be accessed via the menu _Tools_ > _Export_. Detailed explanations
#' of the options and formats can be found in the manual
#' chapter "Import and Export".
#'
#' @inheritParams get_csv
#'
#' @seealso
#' * <https://field.idai.world/manual>
#' * [sf::st_read()]
#'
#' @returns If package 'sf' is available: see [sf::st_read()]. If 'sf' is
#' unavailable, returns the raw GeoJSON string. Both contain the geometries
#' as exported from Field Desktop via the GeoJSON export.
#'
#' @export
#'
#' @examples
#' \dontrun{
#' data <- get_geojson(context = "T1")
#' }
get_geojson <- function(context) {
  pwd <- field_password()
  client <- make_field_client(pwd = pwd)
  ping_field(client)

  query <- list(formatted = "false")
  if (!missing(context)) {
    if (!is.character(context) || length(context) != 1) stop("`context` is not a character of length 1")
    query <- append(query, list(context = context))
  }

  response <- client$get(path = "export/geojson", query = query)
  msg <- handle_field_response(response)

  tmp_path <- tempfile(fileext = ".geojson")
  on.exit(unlink(tmp_path), add = TRUE)

  tmp <- file(tmp_path, "w")
  cat(response$parse(encoding = "UTF-8"), file = tmp)
  close(tmp)

  if(requireNamespace("sf", quietly = TRUE)) {
    data <- sf::st_read(tmp_path)
  } else {
    message("Package 'sf' unavailable. Returning raw geojson-string.")
    data <- readLines(tmp_path, warn = FALSE)
  }

  return(data)
}


