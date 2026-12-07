# Import CSV from Field Desktop to R

Import a category from the currently opened project database. The
functionality corresponds to that of the export tool in Field Desktop
that can be accessed via the menu *Tools* \> *Export*. Detailed
explanations of the options and formats can be found in the manual
chapter "Import and Export".

## Usage

``` r
get_csv(category, context, combineHierarchicalRelations)
```

## Arguments

- category:

  category (character): The name of the category whose data is to be
  imported. Only required for CSV import. Corresponds to the dropdown
  field "Category" in the export user interface in Field Desktop.
  (Default value: "Project")

- context:

  context (character): Specifies the context from which resources are to
  be imported. Possible values are "project" for the entire project or
  the identifier of an operation. Corresponds to the dropdown field
  "Context" in the export user interface in Field Desktop. (Default
  value: "project")

- combineHierarchicalRelations:

  (boolean): Combines hierarchical relations into the simplified
  relation "isChildOf". Only available for CSV import. Corresponds to
  the checkbox "Combine hierarchical relations" in the export user
  interface in Field Desktop. (Default value: TRUE)

## Value

A data.frame of the requested csv export from Field Desktop.

## See also

<https://field.idai.world/manual>

## Examples

``` r
if (FALSE) { # \dontrun{
data <- get_csv(category = "Pottery")
} # }
```
