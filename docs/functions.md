# Functions

Function       | Description
---------------|-------------------------------------
`get_events()` | Get the upcoming events from TeSS

## Get the upcoming events

```r
tessr::get_events()
```

This returns a tibble with one row per upcoming event,
with these columns:

Column       | Description
-------------|----------------------------------------------
`title`      | The title of the event
`url`        | The URL of the event on TeSS
`start_date` | The first day of the event
`end_date`   | The last day of the event
`mode`       | Is the event `Online`, `Onsite` or `Hybrid`?
`location`   | The city and country, if the event is (partly) onsite
