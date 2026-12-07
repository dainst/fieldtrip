#' Export Data from R to Field Desktop
#'
#' Export a category table to the currently opened project database.
#' The functionality corresponds to that of the import tool in Field Desktop
#' that can be accessed via the menu _Tools_ > _Import_. Detailed explanations
#' of the options and formats can be found in the chapter "Import and Export".
#'
#' @param category category (character): The name of the category to which
#'    the data to be exported to Field Desktop belongs. Corresponds to the
#'    dropdown field "Category" in the import user interface in Field Desktop.
#'    (Default value: "Project")
#' @param context context (character): Specifies the context into which
#'    resources are to be exported. Possible values are "project" for the
#'    entire project or the identifier of an operation. Corresponds to the
#'    dropdown field "Context" in the import user interface in Field Desktop.
#'    (Default value: "project")
#'
#' @param merge (boolean): Updates existing resources instead of creating
#'    new ones. Corresponds to the option "Update existing resources" in the
#'    import user interface in Field Desktop. (Default value: FALSE)
#' @param permitDeletions (boolean): Allows fields to be removed during import.
#'    Corresponds to the checkbox "Permit deletions" in the import user
#'    interface in Field Desktop. (Default value: FALSE)
#' @param ignoreUnconfiguredFields (boolean): Does not abort the import if
#'    unconfigured fields are found. Corresponds to the checkbox
#'    "Ignore unconfigured fields" in the import user interface in Field Desktop.
#'    (Default value: FALSE)
#' @param operation (character): The identifier of an operation to which
#'    the exported resources are to be assigned. Corresponds to the dropdown
#'    field "Assign data to an operation" in the import user interface in
#'    Field Desktop. (Default value: not set)
#'
#' @seealso <https://field.idai.world/manual>
#'
#' @returns ...
#' @export
#'
#' @importFrom utils write.csv
#' @importFrom utils capture.output
#'
#' @examples
#' \dontrun{
#' data <- post_csv(data, category = "Pottery", merge = TRUE)
#' }
post_csv <- function(data, category, merge,
                    permitDeletions = FALSE, ignoreUnconfiguredFields = TRUE,
                    operation) {
  pwd <- field_password()
  client <- make_field_client(pwd = pwd)
  ping_field(client)

  query <- list()
  if (!missing(operation)) {
    if (!is.character(operation) || length(operation) != 1) {
      stop("`operation` is not a character of length 1")
    }
    query <- append(query, list(operation = operation))
  }
  if (!missing(category)) {
    if (!is.character(category) || length(category) != 1) {
      stop("`category` is not a character of length 1")
    }
    query <- append(query, list(category = category))
  }
  if (!missing(merge)) {
    merge <- r_boolean_to_ts(merge)
    query <- append(query, list(merge = merge))
  }
  if (!missing(permitDeletions)) {
    permitDeletions <- r_boolean_to_ts(permitDeletions)
    query <- append(query, list(permitDeletions = permitDeletions))
  }
  if (!missing(ignoreUnconfiguredFields)) {
    ignoreUnconfiguredFields <- r_boolean_to_ts(ignoreUnconfiguredFields)
    query <- append(query, list(ignoreUnconfiguredFields = ignoreUnconfiguredFields))
  }

  body <- paste(capture.output(
    write.csv(data, file = stdout(), quote = TRUE, row.names = FALSE, na = "")
  ), collapse = "\n")

  response <- client$post(path = "import/csv",
                          query = query,
                          body = body,
                          headers = list("Content-Type" = "text/csv"))

  msg <- handle_field_response(response)
}
