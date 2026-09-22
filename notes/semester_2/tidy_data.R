raw <- read.csv("/home/pedro/Documents/Programming/r_studies/notes/semester_2/pew.csv", check.names = FALSE)
head(raw)


tidy <- pivot_longer(raw,
                     !religion,
                     names_to = "income",
                     values_to = "count")

?pivot_longer
?pivot_wider

raw_2 <- read.delim("/home/pedro/Documents/Programming/r_studies/notes/semester_2/weather.txt", check.names = FALSE, na.strings = ".")

tidy_2 <- raw_2 |> 
  pivot_longer(
    !c("year", "month", "element"),
    names_to = "day",
    values_to = "count",
    values_drop_na = TRUE
  ) |> 
  pivot_wider(
    names_from = "element",
    values_from = "count"
  )

raw_3 <- read.csv("/home/pedro/Documents/Programming/r_studies/notes/semester_2/titanic2.csv", stringsAsFactors = FALSE)

tidy_3 <- raw_3 |> 
  pivot_longer(
    !c("class", "age", "fate"),
    names_to = "gender",
    values_to = "value"
  ) |> 
  pivot_wider(
    names_from = "fate",
    values_from = "value"
  )
