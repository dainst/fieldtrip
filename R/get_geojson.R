#' Import Geodata from Field Desktop to R
#'
#' Import geodata from the currently opened project database.
#' The functionality corresponds to that of the export tool in Field Desktop
#' that can be accessed via the menu "Tools" ➝ "Export". Detailed explanations
#' of the options and formats can be found in the chapter "Import and Export".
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
  if (response$status_code != 200) {
    msg <- jsonlite::fromJSON(response$parse(encoding = "UTF-8"))
    if ("error" %in% names(msg)) {
      stop(msg$error)
    } else (
      stop(msg)
    )
  }

  tmp_path <- tempfile(fileext = ".geojson")
  tmp <- file(tmp_path, "w")
  cat(response$parse(encoding = "UTF-8"), file = tmp)
  close(tmp)

  if(requireNamespace("sf")) {
    data <- sf::st_read(tmp_path)
  } else {
    message("Package 'sf' unavailable. Returning raw geojson-string.")
    data <- readLines(tmp_path, warn = FALSE)
  }

  unlink(tmp_path)
  return(data)
}


