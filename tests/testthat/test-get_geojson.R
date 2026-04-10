client <- crul::HttpClient$new(
  url = "http://localhost:3000",
  auth = crul::auth("R", pwd = "hallo")
)
check_result <- try(client$get("info")$status_code == 200, silent = TRUE)
if (inherits(check_result, "try-error")) check_result <- FALSE
skip_if_not(
  condition = check_result,
  message = "Field Desktop not available."
)

test_that("fails when password is wrong", {
  Sys.setenv("FIELD_PASSWORD" = "THIS_IS_NEVER_THE_PASSWORD")
  expect_error(get_geojson(), "password")
})

test_that("fails when context is not character(1)", {
  Sys.setenv("FIELD_PASSWORD" = "hallo")
  expect_error(get_geojson(context = c(1, 2, 3)), "character")
  expect_error(get_geojson(context = c("First", "Second")), "character")
})

test_that("returns field errors", {
  Sys.setenv("FIELD_PASSWORD" = "hallo")
  #expect_error(get_geojson(context = "NotAContext"), "NotAContext")
  #expect_error(get_geojson(context = "SU0"), "SU0")
})




# ---------- Geometry
test_that("returns string when sf is unavailable", {
  Sys.setenv("FIELD_PASSWORD" = "hallo")
  with_mocked_bindings(
    requireNamespace = function(...) FALSE,
    .package = "base",
    {
      expect_message(
        result <- get_geojson(context = "T1"),
        "sf"
      )
      expect_type(result, "character")
      expect_length(result, 1)
      expect_true(grepl("identifier", result))
    }
  )
})

# Only SF
skip_if_not_installed("sf")
test_that("returns sf when sf is available", {
  Sys.setenv("FIELD_PASSWORD" = "hallo")
  info <- capture_output(result <- get_geojson(context = "T1"))
  expect_true(grepl("feature collection", info))
  expect_s3_class(result, "sf")
  expect_true("identifier" %in% names(result))
})

