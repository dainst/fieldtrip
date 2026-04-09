#' Import CSV from Field Desktop to R
#'
#' @param category category (character): The name of the category whose data is to be exported. Only required for CSV export. Corresponds to the dropdown field "Category" in the user interface. (Default value: "Project")
#' @param context context (character): Specifies the context from which resources are to be exported. Possible values are "project" for the entire project or the identifier of an operation. Corresponds to the dropdown field "Context" in the user interface. (Default value: "project")
#' @param combineHierarchicalRelations  (boolean): Combines hierarchical relations into the simplified relation "isChildOf". Only available for CSV export. Corresponds to the checkbox "Combine hierarchical relations" in the user interface. (Default value: true)
#'
#' @returns A data.frame of the requested csv Export from Field Desktop.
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
    query <- append(query, list(category = category))
  }
  if (!missing(context)) {
    query <- append(query, list(context = context))
  }
  if (!missing(combineHierarchicalRelations)) {
    if (isTRUE(combineHierarchicalRelations)) combineHierarchicalRelations <- "true"
    if (isFALSE(combineHierarchicalRelations)) combineHierarchicalRelations <- "false"
    query <- append(query, list(combineHierarchicalRelations = combineHierarchicalRelations))
  }

  response <- client$get(path = "export/csv", query = query)
  if (response$status_code != 200) {
    msg <- jsonlite::fromJSON(response$parse(encoding = "UTF-8"))
    stop(msg$reason)
  }

  # add : use parse to get and display errors if request fails
  tmp_path <- tempfile(fileext = ".csv")
  tmp <- file(tmp_path, "w")
  cat(response$parse(encoding = "UTF-8"), file = tmp, sep = "\n")
  close(tmp)

  data <- read.csv(tmp_path)

  return(data)
}


