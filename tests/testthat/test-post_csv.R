client <- make_field_client(pwd = "test_pwd")
check_result <- try(client$get("info")$status_code == 200, silent = TRUE)
if (inherits(check_result, "try-error")) check_result <- FALSE
skip_if_not(
  condition = check_result,
  message = "Field Desktop not available."
)

test_that("", {
  coins <- get_csv("Coin")
  coins$processor <- "R Client"
  expect_no_error(
    post_csv(coins, category = "Coin")
  )
})
