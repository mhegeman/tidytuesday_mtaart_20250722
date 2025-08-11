library(tidyverse)

mta_art <- readr::read_csv('https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-07-22/mta_art.csv')
station_lines <- readr::read_csv('https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-07-22/station_lines.csv')


write_csv(mta_art,
  'data/mta_art.csv'
)

write_csv(station_lines,
  'data/station_lines.csv')
