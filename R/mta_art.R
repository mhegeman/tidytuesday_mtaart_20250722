library(tidyverse)
library(sf)




stations <- read_csv("data/MTA_Subway_Stations_20250810.csv") |>
  janitor::clean_names() |>
  select(gtfs_stop_id, station_id, complex_id, division, line, stop_name, gtfs_latitude, gtfs_longitude)

art <- read_csv('data/mta_art.csv') |>
  filter(agency == "NYCT") |>
  left_join(stations, by = c("station_name" = "stop_name"))


station_lines <- read_csv('data/station_lines.csv')

