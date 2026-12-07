# Ping Field, Stop and Unset password if not running

Ping Field, Stop and Unset password if not running

## Usage

``` r
ping_field(client)
```

## Arguments

- client:

  A crul::HttpClient

## Value

Nothing

## Examples

``` r
if (FALSE) { # \dontrun{
pwd <- field_password()
client <- crul::HttpClient$new(url = "http://localhost:3000",
                               auth = crul::auth("R", pwd = pwd))
ping_field(client)
} # }
```
