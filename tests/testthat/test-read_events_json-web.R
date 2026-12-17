# These tests replace the TeSS website by a mock, so they work offline
create_json_response <- function(status_code = 200) {
  httr2::response(
    status_code = status_code,
    headers = list(`Content-Type` = "application/json"),
    body = charToRaw(
      paste(readLines(get_example_url(), encoding = "UTF-8"), collapse = "\n")
    )
  )
}

test_that("read_events_json reads from the TeSS website", {
  httr2::local_mocked_responses(function(request) create_json_response())
  json <- read_events_json(url = get_tess_url())
  expect_length(json$data, 243)
})

test_that("read_events_json uses a web browser's user agent", {
  user_agent <- NA
  httr2::local_mocked_responses(function(request) {
    user_agent <<- request$options$useragent
    create_json_response()
  })
  read_events_json(url = get_tess_url())
  expect_true(startsWith(user_agent, "Mozilla/5.0"))
})

test_that("read_events_json gives a helpful error when TeSS refuses", {
  httr2::local_mocked_responses(function(request) create_json_response(403))
  expect_error(
    read_events_json(url = get_tess_url()),
    paste0(
      "TeSS refused to give the events at '", get_tess_url(), "' ",
      "(HTTP 403 Forbidden). ",
      "TeSS may block automated requests"
    ),
    fixed = TRUE
  )
})

test_that("read_events_json gives a helpful error for other HTTP errors", {
  httr2::local_mocked_responses(function(request) create_json_response(500))
  expect_error(
    read_events_json(url = get_tess_url()),
    paste0(
      "Cannot get the events at '", get_tess_url(), "' ",
      "(HTTP 500 Internal Server Error)"
    ),
    fixed = TRUE
  )
})

test_that("read_events_json gives a helpful error without a connection", {
  httr2::local_mocked_responses(function(request) {
    stop("Could not resolve host: tess.elixir-europe.org")
  })
  expect_error(
    read_events_json(url = get_tess_url()),
    paste0(
      "Cannot connect to '", get_tess_url(), "'. ",
      "Are you connected to the internet? ",
      "Error message: Could not resolve host: tess.elixir-europe.org"
    ),
    fixed = TRUE
  )
})
