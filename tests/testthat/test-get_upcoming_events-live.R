test_that("get_upcoming_events gets the events from the TeSS website", {
  skip_on_cran()
  skip_if_offline("tess.elixir-europe.org")
  events <- get_upcoming_events()
  expect_gt(nrow(events), 0)
  expect_equal(
    names(events),
    c("title", "url", "tess_url", "start_date", "end_date", "mode", "location")
  )
  expect_true(all(events$mode %in% c("online", "onsite", "hybrid")))
})
