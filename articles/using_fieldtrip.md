# Using fieldtrip: An R Client for Field Desktop

## Introduction

**fieldtrip** is an R client for the [Field Desktop
API](https://field.idai.world/manual), allowing archaeologists to import
and export data between R and
[iDAI.field](https://github.com/dainst/idai-field). This vignette
demonstrates the core functionality:

- **Installation** and setup.
- **General** information on the client.  
- **Importing** data from Field Desktop.
- **Modifying** data in Field Desktop from R.
- **Adding** data to Field Desktop from R.

If you want to use `fieldtrip`, you should make yourself familiar with
the *csv* Import and Export functionality in Field Desktop. You can find
all necessary information in the [Field Desktop
Manual](https://field.idai.world/manual), particularly in the sections
on *csv* and *GeoJSON* import and export, as well as the API.

## Installation

Install `fieldtrip` from GitHub using `remotes`:

``` r

remotes::install_github("dainst/fieldtrip")
```

Load the package:

``` r

library(fieldtrip)
```

> **Note:** Ensure [Field Desktop](https://github.com/dainst/idai-field)
> is running on your computer before using `fieldtrip`.

## General

> **Warning:** All functions in the package are applied to the currently
> opened project. There are examples of changing and exporting data to
> this project in the vignette. If you follow this vignette, make sure
> you use it with Field Desktops `test` project and make yourself
> familiar with the functionality before you use it on an actual project
> database.

### Info about the Field Desktop Client

``` r

# Get info about the currently running Field Desktop client:
info <- get_info()

if (info$activeProject != "test") {
  stop("Not on 'test' project.")
}

# Show the active project:
info$activeProject
```

From the list returned by
[`get_info()`](https://dainst.github.io/fieldtrip/reference/get_info.md),
you can also check which version of Field Desktop you are running, what
other project databases are available, and what your current user name
is.

### Handling Passwords

`fieldtrip` prompts for the Field Desktop local synchronization password
on first use and stores it for the session.

If you need to manually set the password, e.g. for non-interactive
environments, you can do so by modifying the environment variable
`FIELD_PASSWORD`:

``` r

# Manually set the password (e.g., in scripts)
Sys.setenv("FIELD_PASSWORD" = "your_password")
```

You can find your local synchronization password in Field Desktop under
*Settings* \> *Synchronization* \> *Your Password*.

> **Security Note:** Avoid hardcoding passwords in scripts, even local
> ones. While the Field Desktop API is only available in the local
> network, it is not limited to your own personal computer and other
> people on the same local network can gain access to your databases
> using this password, either via synchronization or via scripts.

## Import (from Field to R)

### CSV

Use
[`get_csv()`](https://dainst.github.io/fieldtrip/reference/get_csv.md)
to import a category (e.g., “Layer”) from Field Desktop:

``` r

# Import all layers
layers <- get_csv(category = "Layer")

# Import layers from a specific operation (e.g., "T2")
layers_t2 <- get_csv(category = "Layer", context = "T2")
```

#### Parameters:

- `category`: The category to import (e.g., “Coin”, “Pottery”, “Layer”).
- `context`: The operation identifier if you wish to get the resources
  from a single operation, or “project” (default) to get all resources
  from the project database.
- `combineHierarchicalRelations`: Simplify relations to
  “relations.isChildOf” (default: `TRUE`).

> **See also**: the API section in the [Field Desktop
> Manual](https://field.idai.world/manual).

### GeoJSON

Use
[`get_geojson()`](https://dainst.github.io/fieldtrip/reference/get_geojson.md)
to import geospatial data from Field Desktop:

``` r

# Import all geodata
geodata <- get_geojson()

# Import geodata for operation "T2"
geodata_t2 <- get_geojson(context = "T2")
```

Depending on whether the package `sf` is installed, this wither returns
a raw GeoJSON-string (without `sf`), or a spatial object (with
`sf`).[^1]

``` r

# This will only work if `sf` is installed:
library(sf)
plot(geodata["category"])  # Plot by category
```

## Export (from R to Field)

### Modifying Data

After importing, you can modify the data in R, just as you would in a
`csv` spreadsheet:

``` r

# Example: Change the processor for all layers to "Hannah Mustermann"
layers$processor <- "Hannah Mustermann"

# Example: add on to each shortDescription:
layers$shortDescription.en <- paste(layers$shortDescription.en, "- updated from R!")
```

Use
[`post_csv()`](https://dainst.github.io/fieldtrip/reference/post_csv.md)
to send modified data back to Field Desktop:

``` r

# Update existing coins (merge = TRUE)
post_csv(layers, category = "Layer", merge = TRUE)
```

At this point, you will most likely receive warnings in Field Desktop,
as “Hannah Mustermann” is not configured as a processor by default.

### Adding new Data

You can also add new data from R, just as you would in a `csv`
spreadsheet:

``` r

layers_new <- data.frame(
  identifier = c("SU07", "SU08", "SU09"),
  shortDescription.en = c("added from R", "added from R", "added from R"),
  campaign = c("Test campaign 1", "Test campaign 1", "Test campaign 2")
)

# Create new entries (merge = FALSE, default)
post_csv(layers_new, merge = FALSE, category = "Layer", operation = "T1")
```

#### Parameters:

- `merge`: Update existing records (`TRUE`) or create new ones
  (`FALSE`).
- `permitDeletions`: Allow value deletions (`FALSE` by default).
- `ignoreUnconfiguredFields`: Skip unconfigured fields (`TRUE` by
  default).
- `operation`: Assign data to a specific operation. Alternatively, you
  can specify the operation in the column `relations.isChildOf`.

> **See also**: the API section in the [Field Desktop
> Manual](https://field.idai.world/manual).

## Session Info

``` r

sessionInfo()
```

[^1]: Extended functionality for spatial data may not required for most
    workflows in R, and since `sf` is a particularly heavy package with
    many dependencies, users that do not need it are not bothered with
    this. `sf` is the de-facto standard for geodata processing and
    plotting in R, and therefore users that want to do this will
    probably already have it installed. Otherwise it is recommended.
