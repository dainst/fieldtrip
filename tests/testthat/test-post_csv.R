client <- make_field_client(pwd = "test_pwd")
check_result <- try(client$get("info")$status_code == 200, silent = TRUE)
if (inherits(check_result, "try-error")) check_result <- FALSE
skip_if_not(
  condition = check_result,
  message = "Field Desktop not available."
)
skip_if_not_test_project()

test_that("imported data can be changed and posted", {
  coins <- get_csv("Coin")
  coins$processor <- "R Client"
  # We expect a message such as
  #
  # successfulImports :  2
  # ignoredIdentifiers :  list()
  expect_message(
    post_csv(coins, category = "Coin", merge = TRUE),
    paste0("successfulImports.*.", nrow(coins))
  )
})

test_that("new resources can be added to one operation", {
  to_post <- data.frame(
    identifier = c("NewTestPlace1", "NewTestPlace2")
  )
  expect_no_error(
    suppressMessages(post_csv(to_post, category = "Place"))
  )
})

test_that("new resources can be added to multiple operations", {
  to_post <- data.frame(
    identifier = c("NewTestPottery1", "NewTestPottery2"),
    relations.isChildOf = c("T1", "T2")
  )
  expect_no_error(
    suppressMessages(post_csv(to_post, category = "Pottery"))
  )
})

