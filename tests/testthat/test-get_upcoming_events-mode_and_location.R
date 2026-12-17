test_that("get_upcoming_events gives if an event is online, onsite or hybrid", {
  events <- get_upcoming_events(url = get_example_url())
  expect_equal(events$mode[1], "online")
  expect_equal(events$mode[5], "onsite")
  expect_equal(sum(events$mode == "online"), 89)
  expect_equal(sum(events$mode == "onsite"), 153)
  expect_equal(sum(events$mode == "hybrid"), 1)
})

test_that("get_upcoming_events gives the location of (partly) onsite events", {
  events <- get_upcoming_events(url = get_example_url())
  expect_equal(events$location[5], "London, United Kingdom")
  # An online event that has 'Online' as its city has no location
  expect_true(is.na(events$location[2]))
  expect_true(all(is.na(events$location[events$mode == "online"])))
})
