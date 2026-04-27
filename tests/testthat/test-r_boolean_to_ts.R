test_that("TRUE is returned as 'true'", {
  expect_identical(
    r_boolean_to_ts(TRUE),
    "true"
  )
})

test_that("FALSE is returned as 'false'", {
  expect_identical(
    r_boolean_to_ts(FALSE),
    "false"
  )
})

test_that("NA is returned as 'false'", {
  expect_identical(
    r_boolean_to_ts(NA),
    "false"
  )
})

test_that("error when not logical", {
  expect_error(
    r_boolean_to_ts("not logical"),
    "logical"
  )
})

test_that("handles vectors", {
  expect_identical(
    r_boolean_to_ts(c(FALSE, TRUE, FALSE, NA)),
    c("false", "true", "false", "false")
  )
})
