test_that("create_location uses the city and country", {
  expect_equal(
    create_location(
      city = "London",
      country = "United Kingdom",
      mode = "onsite"
    ),
    "London, United Kingdom"
  )
  expect_equal(
    create_location(city = NA, country = "Belgium", mode = "hybrid"),
    "Belgium"
  )
})

test_that("create_location gives NA when there is no location", {
  expect_true(is.na(create_location(city = NA, country = NA, mode = "onsite")))
  expect_true(
    is.na(create_location(city = "Online", country = NA, mode = "online"))
  )
})
