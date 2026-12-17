#' Get the upcoming events from TeSS
#'
#' Get the upcoming events from TeSS, the ELIXIR Training e-Support System,
#' at <https://tess.elixir-europe.org/events>.
#' @inheritParams read_events_json
#' @return a tibble with one row per event, see [convert_json_to_events]
#'   for its columns
#' @examples
#' # Use the events saved in this package, which works offline
#' get_upcoming_events(url = get_example_url())
#'
#' \donttest{
#'   # Use the events at the TeSS website
#'   get_upcoming_events()
#' }
#' @export
get_upcoming_events <- function(url = get_tess_url()) {
  json <- read_events_json(url = url)
  events <- convert_json_to_events(json)
  check_number_of_events(events, json)
  events
}

#' Check that all events are read
#'
#' Check that the number of events equals the number of events that
#' TeSS reports. If not, gives a helpful error.
#' @param events the events, as created by [convert_json_to_events]
#' @param json the TeSS events as JSON, as read by [read_events_json]
#' @return nothing. Gives an error if not all events are read
#' @examples
#' json <- read_events_json(url = get_example_url())
#' events <- convert_json_to_events(json)
#' check_number_of_events(events, json)
#' @export
check_number_of_events <- function(events, json) {
  reported_number_of_events <- json$meta$`results-count`
  if (is.null(reported_number_of_events)) {
    return(invisible(NULL))
  }
  if (nrow(events) != reported_number_of_events) {
    stop(
      "Got ", nrow(events), " events, ",
      "but TeSS reports ", reported_number_of_events, " events. ",
      "Maybe increase 'per_page' in the URL",
      call. = FALSE
    )
  }
  invisible(NULL)
}
