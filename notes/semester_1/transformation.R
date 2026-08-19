library(tidyverse)

dados <- read.csv("/home/pedro/Documents/Programming/r_studies/notes/data/bnames.csv")
view(dados)
dados %>% 
  filter(soundex == "J500") %>% 
  select(c(name,year)) %>% 
  mutate(ano_menor_2000 = year<2000)
