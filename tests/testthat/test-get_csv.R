client <- make_field_client(pwd = "test_pwd")
check_result <- try(client$get("info")$status_code == 200, silent = TRUE)
if (inherits(check_result, "try-error")) check_result <- FALSE
skip_if_not(
  condition = check_result,
  message = "Field Desktop not available."
)
skip_if_not_test_project()

test_that("imports with API defaults when password is set", {
  Sys.setenv("FIELD_PASSWORD" = "test_pwd")
  data <- get_csv()
  expect_equal(nrow(data), 1)
  expect_equal(data$identifier, c("test"))
  expect_s3_class(data, "data.frame")
})

test_that("fails when password is wrong", {
  Sys.setenv("FIELD_PASSWORD" = "THIS_IS_NEVER_THE_PASSWORD")
  expect_error(get_csv(), "password")
})

test_that("fails when category or context is not character(1)", {
  Sys.setenv("FIELD_PASSWORD" = "test_pwd")
  expect_error(get_csv(category = c(1, 2, 3)), "character")
  expect_error(get_csv(context = c(1, 2, 3)), "character")

  expect_error(get_csv(category = c("Pottery", "Find")), "character")
  expect_error(get_csv(context = c("First", "Second")), "character")
})

test_that("returns field errors", {
  Sys.setenv("FIELD_PASSWORD" = "test_pwd")
  expect_error(get_csv(category = "NotACategory"), "NotACategory")
  expect_error(get_csv(context = "NotAContext"), "NotAContext")
  expect_error(get_csv(context = "SU0"), "SU0")
})

test_that("param only accepts logical (T/F)", {
  Sys.setenv("FIELD_PASSWORD" = "test_pwd")
  expect_error(get_csv(combineHierarchicalRelations = "NotBoolean"))
})
