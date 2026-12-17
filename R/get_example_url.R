#' Get the path to an example file with TeSS events
#'
#' Get the path to a JSON file with the 243 upcoming TeSS events
#' as of 2026-12-17.
#' Use this to work with TeSS events without an internet connection.
#' @return the path to the file, as one character string
#' @examples
#' get_example_url()
#' @export
get_example_url <- function() {
  system.file("extdata", "events.json", package = "tessr", mustWork = TRUE)
}
