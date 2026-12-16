library(nycflights13)
library(tidyverse)

dados <- nycflights13::flights

### Com o banco de dados flights do pacote nycflights13, respondam:

# 1- Find all flights that
# a) Had an arrival delay of two or more hours
# b) Flew to Houston (IAH or HOU)
# c) Departed in summer (July, August, and September)
# d) Arrived more than two hours late, but didn’t leave late
# e) Departed between midnight and 6am (inclusive)

# 2- How many flights have a missing dep_time
# 3- Sort flights to find the most delayed flights (arrival delay)
# 4- Which flights travelled the farthest?
# 5- Select variables containing the word time
# 6- Select variables ending with the word delay
# 7- Add two variable: departed hour and departed minute
# 8- Average departure delay per day (number of flights)
# 9- Plot the average departure delay per day
# 10- Average departure delay by plane (tailnum)


# 1)

# a) 

dados |> 
  filter(
    arr_delay >= 120
  )

# b) 

dados |> 
  filter(
    dest %in% c("IAH", "HOU")
  )

# c)

dados |> 
  filter(
    month %in% c(7, 8, 9)
  )

# d)

dados |> 
  filter(
    arr_delay >= 120,
    dep_delay <= 0
  )

# 2)

dados |> 
  summarise(count = sum(is.na(dep_time)))

# 3)

dados |> 
  arrange(desc(arr_delay))

# 4)

dados |> 
  arrange(desc(distance))

# 5)

dados |> 
  select(
    contains("time")
  )

# 6)

dados |> 
  select(
    ends_with("delay")
  )

# 7)

View(dados |> 
  mutate(
    dep_hour = dep_time %/% 100,
    dep_minute = dep_time %% 100
  ))

# 8)

dados |> 
  group_by(day) |> 
  summarise(average = mean(dep_delay, na.rm = T),
            tot = n())

# 9)

ggplot(dados |> 
         group_by(day) |> 
         summarise(average = mean(dep_delay, na.rm = T),
                   tot = n()), aes(x = day, y = average)) +
  geom_col()

# 10- Average departure delay by plane (tailnum)

dados |> 
  group_by(tailnum) |> 
  summarise(
    average = mean(dep_delay, na.rm = TRUE),
    tot = n()
  )
