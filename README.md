# fieldtrip - Exchange Data between R and Field Desktop

fieldtrip is an R Client for the Field Desktop API (see `API` in the [Field Desktop User Manual](https://field.idai.world/manual)). 

# Dependencies
fieldtrip needs an [iDAI.field / Field Desktop-Client](https://github.com/dainst/idai-field) to be open on the same computer to work. Other than that, the package depends on [crul](https://cran.r-project.org/web/packages/crul/index.html) and [jsonlite](https://cran.r-project.org/web/packages/jsonlite/index.html), both available on CRAN and automatically installed as dependencies. [sf](https://cran.r-project.org/web/packages/sf/index.html) is recommended for processing Geodata after import, but only used if already installed. Consider installing it manually. 

# Installation
You can install the current version of fieldtrip from GitHub using `remotes`:

``` r
remotes::install_github("dainst/fieldtrip", build_vignettes = TRUE)
```

# Basic Workflow

``` r
library(fieldtrip)
coins <- get_csv(category = "Coin")
# Enter your synchronization password as prompted, see Tools > Settings in Field Desktop.
# The password is stored for the rest of the session. 

# Update an attribute:
coins$processor <- "John Doe"

# Send the updated data to Field Desktop
post_csv(coins, category = "Coin", merge = TRUE)

# Get all geodata:
geodata <- get_geojson()
# If `sf` is available:
plot(geodata)

# Or only from one operation:
geodata <- get_geojson(context = "T1")
# If `sf` is available:
plot(geodata)
```