library(hms)
library(lubridate)
library(nycflights13)

data <- nycflights13::flights
View(data)

data |> 
  mutate(
    time = hms(minutes = minute, hours = hour)
  ) |> 
  ggplot(aes(time, arr_delay)) +
  geom_point(alpha = 0.2) + geom_smooth()

#LUBRIDATE

date <- ymd("2019-01-11")
year(date)
day(date)


data |> 
  mutate(
    weekday = wday(time_hour, label = TRUE, abbr = FALSE)
  ) |> 
  group_by(weekday) |> 
  summarise(average = mean(arr_delay, na.rm = TRUE)) |> 
  ggplot(aes(weekday, average)) +
  geom_col()
