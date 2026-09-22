#STRINGS

library(tidyverse)

str_sub(string, start = 1, end = -1)

#string(s) to manipulate
#position of first character to extract within each string
#position of last character to extract within each string

str_sub("Garrett",1, 2) # Ga
str_sub("Garrett",1, 1) # G
str_sub("Garrett", 2) # arrett
str_sub("Garrett", -3) # ett 

g = "Garrett"
str_sub(g, -3) <- "eth"
g

install.packages("babynames")
library(babynames)

data_baby_names <- babynames::babynames

data_baby_names |> 
  mutate(
    last = str_sub(name, -1),
    vowel = (last %in% c("a", "e", "i", "o", "u"))
  ) |> 
  group_by(
    year,
    sex
  ) |> 
  summarise(p_vowel = weighted.mean(vowel, n)) |> 
  ggplot(aes(year, p_vowel, color = sex)) +
  geom_line()
  

