test_that("convert_timestamp_to_date takes the date as is", {
  expect_equal(
    convert_timestamp_to_date("2026-10-01T23:30:00.000Z"),
    as.Date("2026-10-01")
  )
})
