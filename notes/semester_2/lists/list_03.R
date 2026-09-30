library(tidyverse)
library(hms)
library(lubridate)

data_uber <- read.csv2("~/Documents/Programming/r_studies/notes/semester_2/lists/uber.csv")
View(data_uber)

# 1. Com base no banco de dados ‘uber.csv‘, responda os itens a seguir.
# a) Acrescente 1 coluna no banco de dados com a informação completa de data e hora
# de cada corrida.
# b) Acrescente 1 coluna no banco de dados com o dia da semana de cada corrida.
# c) Faça uma tabela com a contagem do número de viagens por dia da semana.
# d) Faça uma tabela com o preço médio da corrida e a temperatura média para cada
# dia da semana.

#a)

data_uber <- data_uber |> 
  mutate(data_hora = ymd_hms(paste(Ano,Mes,Dia,Horario)))

#b)

data_uber <- data_uber |> 
  mutate(dia_semana = wday(data_hora, label = TRUE, abbr = FALSE))

#c)

data_uber |> 
  group_by(dia_semana) |> 
  summarise(n_viagens = n())

#d)

data_uber |> 
  group_by(dia_semana) |> 
  summarise(
    preco_medio = mean(Preço, na.rm = TRUE),
    temperatura_media = mean(Temperatura, na.rm = TRUE)
  )

# 2. Com base no banco de dados ‘uber.csv‘, responda os itens a seguir.
# a) Faça uma tabela com a contagem de corridas para cada hora do dia.
# b) Faça um gráfico da contagem de viagens por hora do dia.
# c) Acrescente 1 coluna com o período do dia.
# d) Faça um gráfico da contagem por período.
# e) Obtenha preço e distância média por período


#a)

data_uber |> 
  group_by(hora_dia = hour(data_hora)) |> 
  summarise(n_corridas = n())

#b)

data_uber |> 
  group_by(hora_dia = hour(data_hora)) |> 
  summarise(n_corridas = n()) |> 
  ggplot(aes(x = hora_dia, y = n_corridas)) +
  geom_col()

#c)

data_uber <- data_uber |> 
  mutate(
    hora_dia = hour(data_hora),
    periodo = case_when(
      hora_dia >= 6 & hora_dia < 12 ~ "Manhã",
      hora_dia >= 12 & hora_dia < 18 ~ "Tarde",
      hora_dia >= 18 & hora_dia < 24 ~ "Noite",
      TRUE ~ "Madrugada"
    )
  )

#d)

data_uber |> 
  group_by(periodo) |> 
  summarise(contagem = n()) |> 
  ggplot(aes(periodo, contagem, fill = periodo)) +
  geom_col()

#e)

data_uber |> 
  group_by(periodo) |> 
  summarise(
    preco_medio = mean(Preço, na.rm = TRUE),
    dist_media = mean(Distância, na.rm = TRUE)
  )
