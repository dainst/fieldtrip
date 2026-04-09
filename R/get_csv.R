#' Import CSV from Field Desktop to R
#'
#' Import a category from the currently opened project database.
#' The functionality corresponds to that of the export tool in Field Desktop
#' that can be accessed via the menu "Tools" ➝ "Export". Detailed explanations
#' of the options and formats can be found in the chapter "Import and Export".
#'
#' @param category category (character): The name of the category whose data
#'    is to be exported. Only required for CSV export. Corresponds to the
#'    dropdown field "Category" in the user interface. (Default value: "Project")
#' @param context context (character): Specifies the context from which
#'    resources are to be exported. Possible values are "project" for the
#'    entire project or the identifier of an operation. Corresponds to the
#'    dropdown field "Context" in the user interface. (Default value: "project")
#' @param combineHierarchicalRelations  (boolean): Combines hierarchical
#'    relations into the simplified relation "isChildOf". Only available for CSV
#'    export. Corresponds to the checkbox "Combine hierarchical relations" in
#'    the user interface. (Default value: TRUE)
#'
#' @seealso <https://field.idai.world/manual>
#'
#' @returns A data.frame of the requested csv export from Field Desktop.
#' @export
#'
#' @examples
#' \dontrun{
#' data <- get_csv(category = "Pottery")
#' }
get_csv <- function(category, context, combineHierarchicalRelations) {
  pwd <- Sys.getenv("FIELD_PASSWORD")
  if (pwd == "" || !is.character(pwd)) {
    # is pwd ever NA? without using unset = NA?
    pwd <- readline("Enter local synchronisation password from Field Desktop: ")
    Sys.setenv("FIELD_PASSWORD" = pwd)
  }

  client <- crul::HttpClient$new(
    url = "http://localhost:3000",
    auth = crul::auth("R", pwd = pwd),
    headers = list(`Content-Type` = "application/json",
                    Accept = "application/json")
  )

  info <- client$get(path = "info")
  info_msg <- jsonlite::fromJSON(info$parse(encoding = "UTF-8"))
  if (info$status_code == 401) {
    Sys.unsetenv("FIELD_PASSWORD")
  }
  if (info$status_code != 200) {
    stop(info_msg$reason)
  }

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
    combineHierarchicalRelations <- as.logical(combineHierarchicalRelations)
    if (isTRUE(combineHierarchicalRelations)) {
      combineHierarchicalRelations <- "true"
    } else if (isFALSE(combineHierarchicalRelations)) {
      combineHierarchicalRelations <- "false"
    } else {
      stop("combineHierarchicalRelations needs to be `TRUE` or `FALSE`")
    }
    query <- append(query, list(combineHierarchicalRelations = combineHierarchicalRelations))
  }

  response <- client$get(path = "export/csv", query = query)
  if (response$status_code != 200) {
    msg <- jsonlite::fromJSON(response$parse(encoding = "UTF-8"))
    if ("error" %in% names(msg)) {
      stop(msg$error)
    } else (
      stop(msg)
    )
  }

  tmp_path <- tempfile(fileext = ".csv")
  tmp <- file(tmp_path, "w")
  cat(response$parse(encoding = "UTF-8"), file = tmp, sep = "\n")
  close(tmp)

  data <- read.csv(tmp_path)
  unlink(tmp_path)

  return(data)
}


