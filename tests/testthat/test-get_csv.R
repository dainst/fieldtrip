client <- crul::HttpClient$new(
  url = "http://localhost:3000",
  auth = crul::auth("R", pwd = "hallo")
)
skip_if_not(
  condition = client$get("info")$status_code == 200,
  message = "Field Desktop not available."
)


test_that("imports with API defaults when password is set", {
  Sys.setenv("FIELD_PASSWORD" = "hallo")
  data <- get_csv()
  expect_equal(nrow(data), 1)
  expect_equal(data$identifier, c("test"))
  expect_s3_class(data, "data.frame")
})

test_that("fails when password is wrong", {
  Sys.setenv("FIELD_PASSWORD" = "THIS_IS_NEVER_THE_PASSWORD")
  expect_error(get_csv(), "password")
})
