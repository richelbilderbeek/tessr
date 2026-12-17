# tessr <img src="man/figures/logo.svg" align="right" height="139" alt="tessr logo" />

[![R-CMD-check](https://github.com/richelbilderbeek/tessr/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main)](https://github.com/richelbilderbeek/tessr/actions/workflows/R-CMD-check.yaml)
[![lint](https://github.com/richelbilderbeek/tessr/actions/workflows/lint.yaml/badge.svg?branch=main)](https://github.com/richelbilderbeek/tessr/actions/workflows/lint.yaml)
[![test-coverage](https://github.com/richelbilderbeek/tessr/actions/workflows/test-coverage.yaml/badge.svg?branch=main)](https://github.com/richelbilderbeek/tessr/actions/workflows/test-coverage.yaml)
[![codecov](https://codecov.io/gh/richelbilderbeek/tessr/branch/main/graph/badge.svg)](https://app.codecov.io/gh/richelbilderbeek/tessr)
[![Create Zensical website](https://github.com/richelbilderbeek/tessr/actions/workflows/create_zensical_website.yaml/badge.svg?branch=main)](https://github.com/richelbilderbeek/tessr/actions/workflows/create_zensical_website.yaml)

R package to get the events of [TeSS](https://tess.elixir-europe.org/events),
the ELIXIR Training e-Support System, using the TeSS JSON API.

- [Website](https://richelbilderbeek.github.io/tessr/)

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
