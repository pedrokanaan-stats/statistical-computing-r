#dplyr

install.packages("dplyr")
install.packages("nycflights13")

library(dplyr)
library(nycflights13)

#Conhecendo os dados

View(flights)
?flights

#Manipulacao de dados

##select: seleciona as variaveis de um data set

?select
voos_1 <- select(flights, month, day, flight, carrier, distance, air_time)

##filter: filtra certo valor das variaveis

?filter
voos_2 <- filter(voos_1, carrier == "AA")

##pipe: %>%  ctrl+shift+m

voos_df <- flights %>%
  select(month, day, flight, carrier, distance, air_time) %>%
  filter(carrier == "AA") %>% 
  mutate(speed = distance/air_time * 60) %>%  #Adiciona novas colunas
  arrange(speed) #Ordena em ordem crescente ou decrescente (desc(x))

atraso_df <- flights %>% 
  group_by(carrier) %>% #Agrupa os dados
  summarise(atraso_medio_chegada = mean(arr_delay, na.rm = TRUE)) %>%  #Resume os dados
  rename(transportadora = carrier) #Renomeia colunas

#DESAFIO

View(flights)

airports
pontualidade_df <- flights %>% 
  group_by(origin) %>% 
  summarise(total_voos = n(), media_atraso_partida = mean(dep_time, na.rm = TRUE)) %>% 
  arrange(total_voos, media_atraso_partida) %>% 
  rename(origem = origin)
