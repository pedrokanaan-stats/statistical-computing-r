library(nycflights13)
library(dplyr)
nycflights13::flights
View(flights)

# 1. Find all flights that:
# a. Had an arrival delay of two or more hours.
# b. Flew to Houston (IAH or HOU).
# c. Departed in summer (July, August, and September).
# d. Arrived more than two hours late, but didn’t leave late.
# e. Departed between midnight and 6am (inclusive).
flights_1 <-flights %>% 
  filter(
    dep_delay >= 2,
    dest == "IAH" | dest == "HOU",
    month %in% c(7,8,9),
    dep_delay <= 0 & arr_delay >= 2,
    hour(time_hour) >= 0 & hour(time_hour) <= 6
    )

View(flights_1)

#2. Which flights have a missing departure time?

flights %>% 
  filter(
    is.na(dep_time)
  )

#3. Sort flights to find the most delayed flights.

flights %>% 
  filter(!is.na(arr_delay)) %>% 
  arrange(desc(arr_delay)) %>% 
  head()

# 4. Which flights travelled the farthest?
 
# 5. Select variables containing the word “time”. (Dica: Use também a função contains.)

flights %>% 
  select(
    contains("time")
  )

# 6. Select variables ending with the word “delay”. (Dica: Use também a função ends_with.)

flights %>% 
  select(
    ends_with("delay")
  )

# 7. Add two variable to the dataset: departed hour and departed minute.

flights %>% 
  mutate(
    departed_hour = dep_time/100,
    departed_minute = dep_time - (departed_hour*100)
  )

# 8. Find the average departure delay (per day) and the number of flights (per day).
# a. Present results in a table.
# b. Plot the average departure delay (per day).

table_8 <- flights %>%
  group_by(day) %>% 
  summarise(media = mean(dep_delay, na.rm = T), number_of_flights = n())

ggplot(table_8, aes(x = day, y = media, fill = day)) +
  geom_col()


# 9. Answer the following questions.
# a. Find the flights not cancelled (departure delay is not NA and arrival delay is not NA).
# b. Find the average departure delay of non-cancelled flights by airplane.
# c. Plot the result b)
# d. Add to table b) the counts (number of observations used to compute each average)
# e. Plot counts x average delay.
# f. Comment on the results c) and e).

a <- flights %>% 
  filter(
    !is.na(dep_delay)
  )

b <- a %>% 
  group_by(tailnum) %>% 
  summarise(average = mean(dep_delay), count_obs = n())

c <- ggplot(b, aes(x = average)) +
  geom_histogram()

e <- ggplot(b, aes(x = count_obs, y = average)) +
  geom_point()
