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

- data:

  category table (data.frame) to be exported to Field Desktop. Needs to
  have at a minimum and 'identifier' columns with values that are unique
  in each project database. All columns must conform to fields and their
  allowed values, see the Field Desktop manual on imports (csv).

- category:

  category (character, default: "Project"): The name of the category to
  which the data to be exported to Field Desktop belongs. Corresponds to
  the dropdown field "Category" in the import user interface in Field
  Desktop.

- merge:

  (boolean): Updates existing resources instead of creating new ones.
  Corresponds to the option "Update existing resources" in the import
  user interface in Field Desktop. (Default value: FALSE)

- permitDeletions:

  (boolean, default: FALSE): Allows fields to be removed during import.
  Corresponds to the checkbox "Permit deletions" in the import user
  interface in Field Desktop.

- ignoreUnconfiguredFields:

  (boolean, default: FALSE): Does not abort the import if unconfigured
  fields are found. Corresponds to the checkbox "Ignore unconfigured
  fields" in the import user interface in Field Desktop.

- operation:

  (character, no default): The identifier of an operation to which the
  exported resources are to be assigned. Corresponds to the dropdown
  field "Assign data to an operation" in the import user interface in
  Field Desktop.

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
