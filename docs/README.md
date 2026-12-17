# tessr

<img src="logo.svg" align="right" height="139" alt="tessr logo" />

`tessr` is an R package to get the upcoming events
listed by [TeSS](https://tess.elixir-europe.org/events),
the ELIXIR Training e-Support System,
using the [TeSS JSON API](https://tess.elixir-europe.org/api/json_api).

## Installation

```r
remotes::install_github("richelbilderbeek/tessr")
```

## Example

```r
library(tessr)
events <- get_upcoming_events()
events
```

## Links

- [Source code](https://github.com/richelbilderbeek/tessr)
- [TeSS events](https://tess.elixir-europe.org/events)
