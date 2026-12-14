#' ---
#' title: "Live code from SOMETHING JENNY IS DOING"
#' author: "Jenny Bryan"
#' date: "`r format(Sys.Date())`"
#' output: github_document
#' ---
#'
#' Use `rmarkdown::render()` on this or, in RStudio, click on the "Compile Report" spiral-notebook icon.
#'
#' ## Where to find this document
#'
#' Shortlink humans can type:
#'
#'   * <http://bit.ly/jenny-live-code>
#'
#' Horrible link that reveals how this is done:
#'
#'   * <https://www.dropbox.com/s/2b8mi4rir23pvnx/jenny-live-code.R?raw=1>
#'
#' Using the `raw=1` query trick for rendering a DropBox-hosted file in the
#' browser:
#'
#'   * <https://www.dropbox.com/en/help/desktop-web/force-download>
#' learned from [Michael Levy](https://twitter.com/ucdlevy).
#'
#' How this works:
#'
#'   * I code live in an R script locally. I save often.
#'   * This file lives in a directory synced to DropBox.
#'   * You open the DropBox file at <http://bit.ly/jenny-live-code> and refresh
#'   as needed.
#'   * Should allow you to see, copy, paste everything I've typed and save the
#'   entire transcript at the end. This file is highly perishable, so save your
#'   own copy if you want it.
#'   * Every now and then the refresh won't work. Just re-open from from the
#'   bit.ly link: <http://bit.ly/jenny-live-code>
#'
#+ setup, include = FALSE
knitr::opts_chunk$set(error = TRUE, collapse = TRUE)

#+ live-code

#' Workshop awesomeness happens here :)

library(purrr)
library(repurrrsive) # data sets with list objects

# An API of Ice And Fire (GoT) [also Star Wars datasets]

str(got_chars)


# How many elements are in got_chars?
length(got_chars)

# Who is the 9th person listed in got_chars?
got_chars[[9]]

# What information is given for this person?
View(got_chars)

# What is the difference between got_chars[9] and got_chars[[9]]?
got_chars[9]
got_chars[[9]]

str(got_chars[9], list.len = 4)
str(got_chars[[9]], list.len = 4)


got_chars[[3]]["name"]


map(got_chars, .f = )
# map(sw_chars, .f = )

got_chars[[1]]["aliases"]
length(got_chars[[1]]["aliases"])
str(got_chars[[1]]["aliases"])
names(str(got_chars[[1]]["aliases"]))

daenerys <- got_chars[[9]]
daenerys[["aliases"]]
length(daenerys[["aliases"]])


map(got_chars, ~ length(.x[["aliases"]]))
# or
map(.x = got_chars, ~ length(.x[["aliases"]]))

map(got_chars, ~ length(.x[["titles"]]))
map(got_chars, ~ length(.x[["allegiances"]]))
map(sw_people, ~ length(.x[["vehicles"]]))

map_chr(got_chars, ~ length(.x[["aliases"]]))
map_chr(got_chars, ~ length(.x[["titles"]]))
map_chr(got_chars, ~ length(.x[["allegiances"]]))
map_chr(sw_people, ~ length(.x[["vehicles"]]))

# map_chr(got_chars, "aliases" %>% length(.))
# map_chr(got_chars, ~ length("titles"))
# map_chr(got_chars, ~ length(.x[["allegiances"]]))
# map_chr(sw_people, ~ length(.x[["vehicles"]]))

map_chr(got_chars, "playedBy")
map(got_chars, "playedBy")
pluck(got_chars, 20, "playedBy")
map(got_chars, 4)
map_chr(got_chars, list("playedBy", 1))


map(sw_vehicles, "pilots")
map_chr(sw_vehicles, "pilots")
map_chr(sw_vehicles, "pilots", .default = NA)
map_chr(sw_vehicles, list("pilots", 1), .default = NA)


map_lgl(got_chars, "alive")
got_chars_named <- set_names(got_chars, map_chr(got_chars, "name"))
map_lgl(got_chars_named, "alive")
map_lgl(got_chars_named, "alive") %>% tibble::enframe()

