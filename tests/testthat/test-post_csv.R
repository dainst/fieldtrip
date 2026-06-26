client <- make_field_client(pwd = "test_pwd")
check_result <- try(client$get("info")$status_code == 200, silent = TRUE)
if (inherits(check_result, "try-error")) check_result <- FALSE
skip_if_not(
  condition = check_result,
  message = "Field Desktop not available."
)
skip_if_not_test_project()

test_that("", {
  coins <- get_csv("Coin")
  coins$processor <- "R Client"
  # Coins will be nrow 2 - as it should be from test project
  expect_message(
    post_csv(coins, category = "Coin", merge = TRUE),
    "successfulImports.*.2"
  )
})

test_that("", {
  coins <- get_csv("Coin")
  coins$processor <- "R Client"
  expect_no_error(
    post_csv(coins, category = "Coin")
  )
})
