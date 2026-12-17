#' Create the location of events
#'
#' Create the location of events from their city and country.
#' Online events have no location, just like at the TeSS website.
#' @param city the cities of the events, `NA` if unknown
#' @param country the countries of the events, `NA` if unknown
#' @param mode the modes of the events:
#'   `"online"`, `"onsite"` or `"hybrid"`
#' @return the locations, as a character vector,
#'   with `NA` for events without a location
#' @examples
#' create_location(
#'   city = c("London", "Online", NA),
#'   country = c("United Kingdom", NA, NA),
#'   mode = c("onsite", "online", "onsite")
#' )
#' @export
create_location <- function(city, country, mode) {
  purrr::pmap_chr(
    list(city, country, mode),
    function(city, country, mode) {
      if (identical(mode, "online")) {
        return(NA_character_)
      }
      parts <- c(city, country)
      parts <- parts[!is.na(parts)]
      if (length(parts) == 0) {
        return(NA_character_)
      }
      paste(parts, collapse = ", ")
    }
  )
}
