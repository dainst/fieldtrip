client <- make_field_client(pwd = "test_pwd")
check_result <- try(client$get("info")$status_code == 200, silent = TRUE)
if (inherits(check_result, "try-error")) check_result <- FALSE
skip_if_not(
  condition = check_result,
  message = "Field Desktop not available."
)
skip_if_not_test_project()

test_that("returns list with the expected items", {
  Sys.setenv("FIELD_PASSWORD" = "test_pwd")
  result <- get_info()
  expect_equal(
    names(result),
    c("version", "projects", "activeProject", "user")
  )
})

test_that("fails when password is wrong", {
  Sys.setenv("FIELD_PASSWORD" = "THIS_IS_NEVER_THE_PASSWORD")
  expect_error(get_info(), "password")
})
