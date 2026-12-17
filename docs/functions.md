# Functions

Function                     | Description
-----------------------------|----------------------------------------------
`get_upcoming_events()`      | Get the upcoming events from TeSS
`get_tess_url()`             | Get the URL of the TeSS JSON API
`get_example_url()`          | Get the path to the example events
`read_events_json()`         | Read the TeSS events as JSON
`convert_json_to_events()`   | Convert the TeSS events from JSON to a tibble

## Get the upcoming events

```r
tessr::get_upcoming_events()
```

This reads the upcoming events from the
[TeSS JSON API](https://tess.elixir-europe.org/api/json_api)
and returns a tibble with one row per event,
with these columns:

Column       | Description
-------------|---------------------------------------------------------
`title`      | The title of the event
`url`        | The URL of the event, at the website of the organizer
`tess_url`   | The URL of the event at TeSS
`start_date` | The first day of the event
`end_date`   | The last day of the event
`mode`       | Is the event `online`, `onsite` or `hybrid`?
`location`   | The city and country of the event, `NA` for online events

## Work offline

```r
tessr::get_upcoming_events(url = tessr::get_example_url())
```

This uses the 243 upcoming events of 2026-12-17,
which are saved in this package.

## Errors

When something goes wrong, `get_upcoming_events()` gives a helpful error message,
for example when TeSS refuses the request, when there is no internet
connection or when the JSON does not look like TeSS events.
