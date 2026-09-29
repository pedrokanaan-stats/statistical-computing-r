library("babynames")
library(tidyverse)
library(stringr)

data <- babynames::babynames

#METHODS

#str_sub

str_sub("Garrett", 1, 2)
str_sub("Garrett", 2)
str_sub("Garrett", -3)

#c

str_c("Lorena", "Pedro", sep = ' & ')

#length

str_length("Pedro")

#dup

str_dup("Pedro", 2)

#pad

str_pad("5", width = 3, side = "left", pad = "0")   # "005"
str_pad("5", width = 3, side = "right", pad = "0")  # "500"
str_pad("5", width = 3, side = "both", pad = "0")   # "050"

#detect

str_detect("Ola mundo", "m")
str_detect("Ola mundo", "Lorena")

#replace

str_replace("Pedro", "o", "Lorena")
str_replace_all("Pedro e Lorena foram passear", "[aeiou]", "*")

#split

str_split("a,bc", ",")

#to_title

str_to_title(c("pEDRO", "lorena", "JANINE"))

"How can we build the 
proportion of boys and girls 
whose name ends in a vowel?"

?weighted.mean

data |> 
  mutate(end_vowl = str_sub(name, -1) %in% c("a", "e", "i", "o", "u")) |> 
  group_by(year, sex) |> 
  summarise(
    proportion = weighted.mean(end_vowl, prop)
  )
