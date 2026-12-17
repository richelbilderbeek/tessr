test_that("get_attribute gives NA for a missing attribute", {
  json <- read_events_json(url = get_example_url())
  expect_equal(get_attribute(json$data[[1]], name = "title"), "UniProt")
  expect_true(is.na(get_attribute(json$data[[1]], name = "city")))
})
