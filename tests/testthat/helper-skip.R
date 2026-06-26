
skip_if_not_test_project <- function() {
  pwd <- field_password()
  client <- make_field_client(pwd = pwd)

  response <- client$get(path = "info")
  tmp <- handle_field_response(response, quietly = TRUE)

  skip_if_not(tmp$activeProject == "test",
              message = "Tests should only be run with project 'test'")
}
