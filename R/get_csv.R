#' Import CSV from Field Desktop to R
#'
#' Import a category from the currently opened project database.
#' The functionality corresponds to that of the export tool in Field Desktop
#' that can be accessed via the menu _Tools_ > _Export_. Detailed explanations
#' of the options and formats can be found in the manual chapter
#' "Import and Export".
#'
#' @param category category (character): The name of the category whose data
#'    is to be imported. Only required for CSV import. Corresponds to the
#'    dropdown field "Category" in the export user interface in Field Desktop.
#'    (Default value: "Project")
#' @param context context (character): Specifies the context from which
#'    resources are to be imported. Possible values are "project" for the
#'    entire project or the identifier of an operation. Corresponds to the
#'    dropdown field "Context" in the export user interface in Field Desktop.
#'    (Default value: "project")
#' @param combineHierarchicalRelations  (boolean): Combines hierarchical
#'    relations into the simplified relation "isChildOf". Only available for CSV
#'    import. Corresponds to the checkbox "Combine hierarchical relations" in
#'    the export user interface in Field Desktop. (Default value: TRUE)
#'
#' @seealso <https://field.idai.world/manual>
#'
#' @returns A data.frame of the requested csv export from Field Desktop.
#' @export
#'
#' @importFrom utils read.csv
#'
#' @examples
#' \dontrun{
#' data <- get_csv(category = "Pottery")
#' }
get_csv <- function(category, context, combineHierarchicalRelations) {
  pwd <- field_password()
  client <- make_field_client(pwd = pwd)
  ping_field(client)

  query <- list()
  if (!missing(category)) {
    if (!is.character(category) || length(category) != 1) stop("`category` is not a character of length 1")
    query <- append(query, list(category = category))
  }
  if (!missing(context)) {
    if (!is.character(context) || length(context) != 1) stop("`context` is not a character of length 1")
    query <- append(query, list(context = context))
  }
  if (!missing(combineHierarchicalRelations)) {
    combineHierarchicalRelations <- r_boolean_to_ts(combineHierarchicalRelations)
    query <- append(query, list(combineHierarchicalRelations = combineHierarchicalRelations))
  }

  response <- client$get(path = "export/csv", query = query)
  msg <- handle_field_response(response)

  tmp_path <- tempfile(fileext = ".csv")
  on.exit(unlink(tmp_path), add = TRUE)

  tmp <- file(tmp_path, "w")
  cat(response$parse(encoding = "UTF-8"), file = tmp, sep = "\n")
  close(tmp)

  data <- read.csv(tmp_path, na.strings = c("", " "), check.names = FALSE)


  return(data)
}


