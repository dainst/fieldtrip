#' Export Data from R to Field Desktop
#'
#' Export a category table to the currently opened project database.
#' The functionality corresponds to that of the import tool in Field Desktop
#' that can be accessed via the menu "Tools" ➝ "Import". Detailed explanations
#' of the options and formats can be found in the chapter "Import and Export".
#'
#' @param category category (character): The name of the category to which
#'    the data to be imported into Field Desktop belongs. Corresponds to the
#'    dropdown field "Category" in the user interface. (Default value: "Project")
#' @param context context (character): Specifies the context from which
#'    resources are to be exported. Possible values are "project" for the
#'    entire project or the identifier of an operation. Corresponds to the
#'    dropdown field "Context" in the user interface. (Default value: "project")
#'
#' @param merge (boolean): Updates existing resources instead of creating
#'    new ones. Corresponds to the option "Update existing resources" in the
#'    user interface. (Default value: FALSE)
#' @param permitDeletions (boolean): Allows fields to be removed during import.
#'    Corresponds to the checkbox "Permit deletions" in the user
#'    interface. (Default value: FALSE)
#' @param ignoreUnconfiguredFields (boolean): Does not abort the import if
#'    unconfigured fields are found. Corresponds to the checkbox
#'    "Ignore unconfigured fields" in the user interface. (Default value: FALSE)
#' @param operation (character): The identifier of an operation to which
#'    the imported resources are to be assigned. Corresponds to the dropdown
#'    field "Assign data to an operation" in the user interface.
#'    (Default value: not set)
#'
#' @seealso <https://field.idai.world/manual>
#'
#' @returns ...
#' @export
#'
#' @examples
#' \dontrun{
#' data <- post_csv(data, category = "Pottery", marge = TRUE)
#' }
post_csv <- function(data, category, merge = TRUE,
                    permitDeletions = FALSE, ignoreUnconfiguredFields = TRUE,
                    operation) {
  pwd <- field_password()
  client <- make_field_client(pwd = pwd)
  ping_field(client)

  query <- list()
  if (!missing(category)) {
    if (!is.character(category) || length(category) != 1) stop("`category` is not a character of length 1")
    query <- append(query, list(category = category))
  }
  if (!missing(merge)) {
    merge <- as.logical(merge)
    if (isTRUE(merge)) {
      merge <- "true"
    } else if (isFALSE(merge)) {
      merge <- "false"
    } else {
      stop("merge needs to be `TRUE` or `FALSE`")
    }
    query <- append(query, list(merge = merge))
  }

  body <- paste(capture.output(
    write.csv(data, file = stdout(), quote = TRUE, row.names = FALSE, na = "")
  ), collapse = "\n")

  response <- client$post(path = "import/csv",
                          query = query,
                          body = body,
                          headers = list("Content-Type" = "text/csv"))

  handle_field_response(response)

  return(data)
}
