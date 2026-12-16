library(tidyverse)
library(nycflights13)
?nycflights13::flights
data_base <- nycflights13::flights

### Com o banco de dados flights do pacote nycflights13, respondam:

# 1- Find all flights that

#a) Had an arrival delay of two or more hours

data_base |> 
  filter(
    arr_delay >= 2
  )

# b) Flew to Houston (IAH or HOU)

data_base |>
  filter(
    dest %in% c("IAH", "HOU")
  )

# c) Departed in summer (July, August, and September)

data_base |> 
  filter(
    month %in% c(7,8,9)
  )

# d) Arrived more than two hours late, but didn’t leave late

data_base |> 
  filter(
    arr_delay > 2,
    dep_delay >= 0
  )

# e) Departed between midnight and 6am (inclusive)

data_base |> 
  filter(
    (dep_time >= 0) & (dep_time <= 600)
  )

# 2- How many flights have a missing dep_time

data_base |> 
  filter(
    is.na(dep_time)
  ) |> 
  summarise(
    tot_na = n()
  )

# 3- Sort flights to find the most delayed flights (arrival delay)

data_base |> 
  arrange(
    desc(arr_delay)
  )

# 4- Which flights travelled the farthest?

data_base |> 
  arrange(
    desc(distance)
  )

# 5- Select variables containing the word time

data_base |> 
  select(
    contains("time")
  )

# 6- Select variables ending with the word delay

data_base |> 
  select(
    ends_with("delay")
  )

# 7- Add two variable: departed hour and departed minute

data_base |> 
  mutate(
    departed_hour = dep_time %/% 100,
    departed_minute = dep_time %% 100
  )

# 8- Average departure delay per day (number of flights)

average_flights <- data_base |> 
  group_by(day) |> 
  summarise(
    average = mean(dep_delay, na.rm = T)
  )

# 9- Plot the average departure delay per day

ggplot(average_flights, aes(x = day, y = average)) +
  geom_col() +
  scale_size_discrete()

# 10- Average departure delay by plane (tailnum)

data_base |> 
  group_by(tailnum) |> 
  summarise(avarage = mean(dep_delay, na.rm = T))
