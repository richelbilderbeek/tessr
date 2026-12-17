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
  if (!is.character(url) || length(url) != 1 || is.na(url)) {
    stop(
      "'url' must be one character string. ",
      "Actual value: ", paste(utils::capture.output(dput(url)), collapse = ""),
      call. = FALSE
    )
  }
  if (is_web_url(url)) {
    text <- read_text_from_web(url)
  } else {
    text <- read_text_from_file(url)
  }
  convert_text_to_json(text, url = url)
}

#' Read text from a file
#'
#' Read text from a file. Gives a helpful error if the file is absent.
#' @inheritParams read_events_json
#' @return the text, as one character string
#' @examples
#' text <- read_text_from_file(url = get_example_url())
#' substr(text, 1, 80)
#' @export
read_text_from_file <- function(url) {
  if (!file.exists(url)) {
    stop(
      "Cannot find the file '", url, "'. ",
      "'url' must be a URL starting with 'https://' ",
      "or the path to an existing file",
      call. = FALSE
    )
  }
  lines <- readLines(url, warn = FALSE, encoding = "UTF-8")
  paste(lines, collapse = "\n")
}

#' Determine if a URL is a web URL
#'
#' Determine if a URL is a web URL, that is,
#' if it starts with `http://` or `https://`.
#' @inheritParams read_events_json
#' @return `TRUE` if the URL is a web URL, `FALSE` if it is (likely) a file
#' @examples
#' is_web_url(get_tess_url())
#' is_web_url(get_example_url())
#' @export
is_web_url <- function(url) {
  stringr::str_detect(url, "^https?://")
}

#' Convert text to JSON
#'
#' Convert text, as read from the TeSS JSON API or a file, to JSON.
#' @param text the text, as one character string
#' @inheritParams read_events_json
#' @return the JSON, as a list
#' @examples
#' convert_text_to_json('{"data": []}', url = "example.json")
#' @export
convert_text_to_json <- function(text, url) {
  tryCatch(
    jsonlite::parse_json(text),
    error = function(error) {
      stop(
        "Cannot read the events at '", url, "': ",
        "the text is not valid JSON. ",
        "The text starts with: '", stringr::str_trunc(text, 80), "'",
        call. = FALSE
      )
    }
  )
}
