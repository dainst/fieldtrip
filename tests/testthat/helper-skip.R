
skip_if_not_test_project <- function() {
  tmp <- get_info()

  skip_if_not(tmp$activeProject == "test",
              message = "Tests should only be run with project 'test'")
}
