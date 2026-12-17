#' Convert the TeSS events from JSON to a tibble
#'
#' Convert the TeSS events from JSON, as read by [read_events_json],
#' to a tibble with one row per event.
#' @param json the TeSS events as JSON, as read by [read_events_json]
#' @return a tibble with one row per event, with columns:
#'   * `title`: the title of the event
#'   * `url`: the URL of the event, at the website of the organizer
#'   * `tess_url`: the URL of the event at TeSS
#'   * `start_date`: the first day of the event
#'   * `end_date`: the last day of the event
#'   * `mode`: is the event `"online"`, `"onsite"` or `"hybrid"`?
#'   * `location`: the city and country of the event,
#'     `NA` for online events, see [create_location]
#' @examples
#' json <- read_events_json(url = get_example_url())
#' convert_json_to_events(json)
#' @export
convert_json_to_events <- function(json) {
  if (!"data" %in% names(json)) {
    stop(
      "The JSON does not look like TeSS events: it has no 'data' element. ",
      "Names of the elements: ", toString(names(json)),
      call. = FALSE
    )
  }
  events <- json$data
  mode <- purrr::map_chr(events, get_attribute, name = "presence")
  tibble::tibble(
    title = purrr::map_chr(events, get_attribute, name = "title"),
    url = purrr::map_chr(events, get_attribute, name = "url"),
    tess_url = paste0(
      "https://tess.elixir-europe.org",
      purrr::map_chr(events, function(event) event$links$self)
    ),
    start_date = convert_timestamp_to_date(
      purrr::map_chr(events, get_attribute, name = "start")
    ),
    end_date = convert_timestamp_to_date(
      purrr::map_chr(events, get_attribute, name = "end")
    ),
    mode = mode,
    location = create_location(
      city = purrr::map_chr(events, get_attribute, name = "city"),
      country = purrr::map_chr(events, get_attribute, name = "country"),
      mode = mode
    )
  )
}

#' Get an attribute of one event
#'
#' Get an attribute of one event, as a character string.
#' @param event one event, from the JSON read by [read_events_json]
#' @param name the name of the attribute, for example `"title"`
#' @return the attribute as one character string,
#'   or `NA` if the event does not have that attribute
#' @examples
#' json <- read_events_json(url = get_example_url())
#' get_attribute(json$data[[1]], name = "title")
#' @export
get_attribute <- function(event, name) {
  value <- event$attributes[[name]]
  if (is.null(value)) {
    return(NA_character_)
  }
  as.character(value)
}
