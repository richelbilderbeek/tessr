test_that("get_upcoming_events gives one row per event", {
  events <- get_upcoming_events(url = get_example_url())
  expect_true(tibble::is_tibble(events))
  expect_equal(nrow(events), 243)
})

test_that("get_upcoming_events gives the title and URLs of each event", {
  events <- get_upcoming_events(url = get_example_url())
  expect_equal(events$title[1], "UniProt")
  expect_equal(
    events$url[1],
    "https://www.ebi.ac.uk/training/events/uniprot-2026-2027"
  )
  expect_equal(
    events$tess_url[1],
    paste0(
      "https://tess.elixir-europe.org/events/",
      "uniprot-b58010bb-9cd8-41a5-b74b-20bbdbddeff2"
    )
  )
  expect_false(anyNA(events$title))
  expect_true(
    all(startsWith(events$tess_url, "https://tess.elixir-europe.org/events/"))
  )
})

test_that("check_number_of_events accepts JSON without a reported count", {
  json <- read_events_json(url = get_example_url())
  events <- convert_json_to_events(json)
  json$meta <- NULL
  expect_silent(check_number_of_events(events, json))
})
