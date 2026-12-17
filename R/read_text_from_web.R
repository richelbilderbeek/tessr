#' Read text from the web
#'
#' Read text from the web, using the user agent of a web browser,
#' as TeSS blocks some automated requests.
#' Gives a helpful error when this fails.
#' @inheritParams read_events_json
#' @return the text, as one character string
#' @examples
#' \donttest{
#'   text <- read_text_from_web(url = get_tess_url())
#'   substr(text, 1, 80)
#' }
#' @export
read_text_from_web <- function(url) {
  request <- httr2::request(url) |>
    httr2::req_user_agent(get_user_agent()) |>
    httr2::req_error(is_error = function(response) FALSE)
  response <- tryCatch(
    httr2::req_perform(request),
    error = function(error) {
      stop(
        "Cannot connect to '", url, "'. ",
        "Are you connected to the internet? ",
        "Error message: ", conditionMessage(error),
        call. = FALSE
      )
    }
  )
  status <- paste0(
    "HTTP ", httr2::resp_status(response), " ",
    httr2::resp_status_desc(response)
  )
  if (httr2::resp_status(response) == 403) {
    stop(
      "TeSS refused to give the events at '", url, "' (", status, "). ",
      "TeSS may block automated requests",
      call. = FALSE
    )
  }
  if (httr2::resp_is_error(response)) {
    stop(
      "Cannot get the events at '", url, "' (", status, ")",
      call. = FALSE
    )
  }
  httr2::resp_body_string(response)
}

#' Get the user agent of a web browser
#'
#' Get the user agent of a web browser, as TeSS blocks some
#' automated requests, such as those by `wget`.
#' @return the user agent, as one character string
#' @examples
#' get_user_agent()
#' @export
get_user_agent <- function() {
  "Mozilla/5.0 (X11; Linux x86_64; rv:133.0) Gecko/20100101 Firefox/133.0"
}
