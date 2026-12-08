<!-- badges: start -->
[![R-CMD-check](https://github.com/dainst/fieldtrip/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/dainst/fieldtrip/actions/workflows/R-CMD-check.yaml)
[![Package documentation](https://img.shields.io/badge/Docs-fieldtrip-green)](https://dainst.github.io/fieldtrip/)
<!-- badges: end -->

# Let your excavation data take a field trip!

**fieldtrip** is an R Client for the Field Desktop API, enabling: 

- **Seamless data exchange** between R and Field Desktop. 
- **bulk modification and addition**, e.g. for data migrations from other documentation software, data quality improvements, or transformation of legacy data.
- **(Reproducible) data analysis** and **semi-automated workflows** in R. You have to write the same report every year? Instead of compiling everything manually, simply prepare a script and run it again each time with your updated / current data. 

For more details, see the [Field Desktop User Manual](https://field.idai.world/manual) (API) or the [package documentation](https://dainst.github.io/fieldtrip/).

## Development Status

> [!WARNING]  
> This package is under development and not ready to be released. Use at your own risk. 
> Package behaviour may not be consistent in a future release.

# Dependencies
fieldtrip needs an [iDAI.field / Field Desktop-Client](https://github.com/dainst/idai-field) to be open on the same computer to work. Other than that, the package depends on [crul](https://cran.r-project.org/web/packages/crul/index.html) and [jsonlite](https://cran.r-project.org/web/packages/jsonlite/index.html), both available on CRAN and automatically installed as dependencies. [sf](https://cran.r-project.org/web/packages/sf/index.html) is recommended for processing Geodata after import, but only used if already installed. Consider installing it manually. 

# Installation & Documentation
You can install the current version of fieldtrip from GitHub using `remotes`:

``` r
remotes::install_github("dainst/fieldtrip", build_vignettes = TRUE)
```

Check out the "Using fieldtrip" vignette in R: 
``` r
vignette("using_fieldtrip")
```
You can also find it online, along with the [package reference](https://dainst.github.io/fieldtrip/). 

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
