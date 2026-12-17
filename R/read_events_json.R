#' Read the TeSS events as JSON
#'
#' Read the TeSS events as JSON, from the TeSS website or from a file.
#' @param url the URL of the TeSS JSON API, as given by [get_tess_url],
#'   or the path to a file, such as given by [get_example_url]
#' @return the JSON, as a list
#' @examples
#' json <- read_events_json(url = get_example_url())
#' length(json$data)
#' @export
read_events_json <- function(url = get_tess_url()) {
  jsonlite::read_json(url)
}
