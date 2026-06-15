library(nycflights13)
library(tidyverse)

?flights
View(flights)

df_flights <- flights %>% 
  filter(dep_delay > 120) %>% 
  arrange(year, month, day, dep_time)
