#' Get the URL of the TeSS events
#'
#' Get the URL of the TeSS JSON API that lists all upcoming events.
#' @return the URL, as one character string
#' @examples
#' get_tess_url()
#' @export
get_tess_url <- function() {
  "https://tess.elixir-europe.org/events?format=json_api&per_page=5000"
}
