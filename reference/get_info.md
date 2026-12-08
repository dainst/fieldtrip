# Get Info on Field Desktop

Access Field Desktops 'info' endpoint.

## Usage

``` r
get_info()
```

## Value

A list that contains the response of Field Desktop "info" endpoint. This
holds:

- `version` : The version of Field Desktop currently running.

- `projects` : A list of available projects in Field Desktop.

- `activeProject` : The identifier of the project which is currently
  opened in Field Desktop.

- `user` : The name set as user name in Field Desktop. Modifications are
  tracked under this name.

## Examples

``` r
if (FALSE) { # \dontrun{
info <- get_info()
} # }
```
