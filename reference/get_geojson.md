# Import Geodata from Field Desktop to R

Import geodata from the currently opened project database. The
functionality corresponds to that of the export tool in Field Desktop
that can be accessed via the menu *Tools* \> *Export*. Detailed
explanations of the options and formats can be found in the manual
chapter "Import and Export".

## Usage

``` r
get_geojson(context)
```

## Arguments

- context:

  context (character): Specifies the context from which resources are to
  be imported. Possible values are "project" for the entire project or
  the identifier of an operation. Corresponds to the dropdown field
  "Context" in the export user interface in Field Desktop. (Default
  value: "project")

## Value

If package 'sf' is available: see
[`sf::st_read()`](https://r-spatial.github.io/sf/reference/st_read.html).
If 'sf' is unavailable, returns the raw GeoJSON string. Both contain the
geometries as exported from Field Desktop via the GeoJSON export.

## See also

- <https://field.idai.world/manual>

- [`sf::st_read()`](https://r-spatial.github.io/sf/reference/st_read.html)

## Examples

``` r
if (FALSE) { # \dontrun{
data <- get_geojson(context = "T1")
} # }
```
