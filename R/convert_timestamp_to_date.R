#' Convert a TeSS timestamp to a date
#'
#' Convert a TeSS timestamp, such as `"2026-10-01T09:00:00.000Z"`, to a date.
#' TeSS gives the local time of the event,
#' even though the timestamp ends with `Z`,
#' hence the date is taken as is,
#' without converting it to another timezone.
#' @param timestamp one or more TeSS timestamps, as character strings
#' @return the dates, as a `Date` vector
#' @examples
#' convert_timestamp_to_date("2026-10-01T09:00:00.000Z")
#' @export
convert_timestamp_to_date <- function(timestamp) {
  pattern <- "^[0-9]{4}-[0-9]{2}-[0-9]{2}T"
  is_valid <- is.na(timestamp) | stringr::str_detect(timestamp, pattern)
  if (!all(is_valid)) {
    stop(
      "Cannot convert the TeSS timestamp '", timestamp[!is_valid][1], "' ",
      "to a date. ",
      "A TeSS timestamp looks like '2026-10-01T09:00:00.000Z'",
      call. = FALSE
    )
  }
  as.Date(stringr::str_sub(timestamp, 1, 10))
}
