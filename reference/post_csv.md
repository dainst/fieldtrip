# Export Data from R to Field Desktop

Export a category table to the currently opened project database. The
functionality corresponds to that of the import tool in Field Desktop
that can be accessed via the menu *Tools* \> *Import*. Detailed
explanations of the options and formats can be found in the chapter
"Import and Export".

## Usage

``` r
post_csv(
  data,
  category,
  merge,
  permitDeletions = FALSE,
  ignoreUnconfiguredFields = TRUE,
  operation
)
```

## Arguments

- category:

  category (character): The name of the category to which the data to be
  exported to Field Desktop belongs. Corresponds to the dropdown field
  "Category" in the import user interface in Field Desktop. (Default
  value: "Project")

- merge:

  (boolean): Updates existing resources instead of creating new ones.
  Corresponds to the option "Update existing resources" in the import
  user interface in Field Desktop. (Default value: FALSE)

- permitDeletions:

  (boolean): Allows fields to be removed during import. Corresponds to
  the checkbox "Permit deletions" in the import user interface in Field
  Desktop. (Default value: FALSE)

- ignoreUnconfiguredFields:

  (boolean): Does not abort the import if unconfigured fields are found.
  Corresponds to the checkbox "Ignore unconfigured fields" in the import
  user interface in Field Desktop. (Default value: FALSE)

- operation:

  (character): The identifier of an operation to which the exported
  resources are to be assigned. Corresponds to the dropdown field
  "Assign data to an operation" in the import user interface in Field
  Desktop. (Default value: not set)

- context:

  context (character): Specifies the context into which resources are to
  be exported. Possible values are "project" for the entire project or
  the identifier of an operation. Corresponds to the dropdown field
  "Context" in the import user interface in Field Desktop. (Default
  value: "project")

## Value

...

## See also

<https://field.idai.world/manual>

## Examples

``` r
if (FALSE) { # \dontrun{
data <- post_csv(data, category = "Pottery", merge = TRUE)
} # }
```
