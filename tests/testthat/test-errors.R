test_that("read_events_json gives a helpful error for an invalid url", {
  expect_error(
    read_events_json(url = 42),
    "'url' must be one character string"
  )
  expect_error(
    read_events_json(url = c("a.json", "b.json")),
    "'url' must be one character string"
  )
  expect_error(
    read_events_json(url = NA_character_),
    "'url' must be one character string"
  )
})

test_that("read_events_json gives a helpful error for a missing file", {
  expect_error(
    read_events_json(url = "absent.json"),
    paste0(
      "Cannot find the file 'absent.json'. ",
      "'url' must be a URL starting with 'https://' ",
      "or the path to an existing file"
    ),
    fixed = TRUE
  )
})

test_that("read_events_json gives a helpful error for a file without JSON", {
  path <- tempfile(fileext = ".json")
  writeLines("<html>This is not JSON</html>", path)
  expect_error(
    read_events_json(url = path),
    "Cannot read the events at '.*': the text is not valid JSON"
  )
  file.remove(path)
})

test_that("convert_json_to_events gives a helpful error for other JSON", {
  expect_error(
    convert_json_to_events(list(something = "else")),
    "The JSON does not look like TeSS events: it has no 'data' element"
  )
})

test_that("convert_timestamp_to_date gives a helpful error", {
  expect_error(
    convert_timestamp_to_date("1 October 2026"),
    paste0(
      "Cannot convert the TeSS timestamp '1 October 2026' to a date. ",
      "A TeSS timestamp looks like '2026-10-01T09:00:00.000Z'"
    ),
    fixed = TRUE
  )
  expect_true(is.na(convert_timestamp_to_date(NA_character_)))
})

test_that("get_upcoming_events gives an error if not all events are read", {
  json <- read_events_json(url = get_example_url())
  json$data <- json$data[1:100]
  path <- tempfile(fileext = ".json")
  jsonlite::write_json(json, path, auto_unbox = TRUE, null = "null")
  expect_error(
    get_upcoming_events(url = path),
    paste0(
      "Got 100 events, but TeSS reports 243 events. ",
      "Maybe increase 'per_page' in the URL"
    ),
    fixed = TRUE
  )
  file.remove(path)
})
