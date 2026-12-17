test_that("get_tess_url gives the URL of the TeSS JSON API", {
  url <- get_tess_url()
  expect_true(startsWith(url, "https://tess.elixir-europe.org/events?"))
  expect_true(grepl("format=json_api", url, fixed = TRUE))
})
