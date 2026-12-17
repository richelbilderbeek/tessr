test_that("get_events gives one row per event", {
  events <- get_events(url = get_example_url())
  expect_true(tibble::is_tibble(events))
  expect_equal(nrow(events), 243)
})

test_that("get_events gives the title and URL of each event", {
  events <- get_events(url = get_example_url())
  expect_equal(events$title[1], "UniProt")
  expect_equal(
    events$url[1],
    paste0(
      "https://tess.elixir-europe.org/events/",
      "uniprot-b58010bb-9cd8-41a5-b74b-20bbdbddeff2"
    )
  )
  expect_false(anyNA(events$title))
  expect_true(
    all(startsWith(events$url, "https://tess.elixir-europe.org/events/"))
  )
})
