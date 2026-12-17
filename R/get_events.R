#' Get the upcoming events from TeSS
#'
#' Get the upcoming events from TeSS, the ELIXIR Training e-Support System,
#' at <https://tess.elixir-europe.org/events>.
#' @inheritParams read_events_json
#' @return a tibble with one row per event, see [convert_json_to_events]
#'   for its columns
#' @examples
#' # Use the events saved in this package, which works offline
#' get_events(url = get_example_url())
#'
#' \donttest{
#'   # Use the events at the TeSS website
#'   get_events()
#' }
#' @export
get_events <- function(url = get_tess_url()) {
  json <- read_events_json(url = url)
  convert_json_to_events(json)
}
