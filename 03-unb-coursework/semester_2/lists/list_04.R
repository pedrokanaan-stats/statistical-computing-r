library(tidyverse)

base_original = read.csv2("~/Documents/Programming/r_studies/notes/semester_2/lists/clientes.csv")  

dados_clientes <- base_original  
View(dados_clientes)

# 1. Com base no banco de dados ‘clientes.csv‘, responda os itens a seguir usando funções
# do pacote ‘dplyr‘.
# a) Selecione apenas as colunas ‘nome‘, ‘segmento‘, ‘valor‘ e ‘status‘.
# b) Filtre apenas os clientes ativos com valor maior que 300.
# c) Crie uma nova coluna chamada valor_desconto, considerando desconto de 10%
# sobre o valor original.
# d) Faça uma tabela com o valor médio e o número de clientes por segmento.


#a)

dados_clientes |> 
  select(nome,segmento, valor, status)

#b)

dados_clientes |> 
  filter(
    status == "ativo",
    valor > 300
  )

#c)

dados_clientes <- dados_clientes |> 
  mutate(
    valor_desconto = 0.9 * valor
  )

#d)

dados_clientes |> 
  group_by(segmento) |> 
  summarise(
    valor_medio = mean(valor, na.rm = T),
    numero_clientes = n()
  )


# 2. Com base na variável ‘nome‘, responda os itens a seguir usando funções do pacote
# ‘stringr‘.
# a) Crie uma coluna chamada primeiro_nome contendo apenas o primeiro nome de
# cada cliente.
# b) Crie uma coluna chamada ‘sobrenome‘ contendo apenas o último sobrenome de
# cada cliente.
# c) Transforme os nomes dos clientes para letras maiúsculas.
# d) Identifique quais nomes possuem a letra ‘a‘, desconsiderando maiúsculas e minúsculas.

View(dados_clientes)

#a)


?separate_longer_delim

dados_clientes <- dados_clientes |> 
  mutate(
    primeiro_nome = str_sub(nome, 1, str_locate(nome, " ")[,1] -1)
  )

#b)

dados_clientes <- dados_clientes |> 
  mutate(
    sobrenome = str_sub(nome, str_locate(nome, " ")[,1] + 1, -1)
  )

#c)

dados_clientes <- dados_clientes |> 
  mutate(
    nome = str_to_upper(nome)
  )

#d)

dados_clientes |> 
  select(nome) |> 
  filter(str_detect(nome, "[Aa]"))


# 3. Com base na variável ‘segmento‘, responda os itens a seguir usando funções do pacote
# ‘forcats‘.
# a) Transforme ‘segmento‘ em fator.
# b) Reordene os níveis de ‘segmento‘ pelo valor médio de ‘valor‘. Depois calcule o valor
# médio para cada segmento.
# c) Faça um gráfico de barras com a quantidade de clientes por segmento, ordenando
# os segmentos por frequência.


View(dados_clientes)

#a)

dados_clientes <- dados_clientes |> 
  mutate(
    segmento = as_factor(segmento)
  )

#b)

?fct_reorder

dados_clientes <- dados_clientes |> 
  mutate(
    segmento = fct_reorder(segmento, valor, .fun = mean)
  )

#c)

dados_clientes |> 
  group_by(segmento) |> 
  summarise(quantidade_clientes = n()) |> 
  ggplot(aes(x = fct_rev(fct_infreq(segmento)), y = quantidade_clientes)) +
  geom_col()


# 4. Com base na variável data_cadastro, responda os itens a seguir usando funções do
# pacote ‘lubridate‘.
# a) Converta a variável data_cadastro para o formato de data.
# b) Crie colunas com o ano, o mês e o dia do cadastro.
# c) Crie uma coluna com o dia da semana do cadastro.
# d) Faça uma tabela com a contagem de cadastros por mês.


View(dados_clientes)
library(lubridate)
library(hms)

#a)

dados_clientes <- dados_clientes |> 
  mutate(
    data_cadastro = ymd(data_cadastro)
  )

#b)

dados_clientes <- dados_clientes |> 
  mutate(
    ano = year(data_cadastro),
    mes = month(data_cadastro, label = TRUE),
    dia = day(data_cadastro)
  )

#c)

dados_clientes <- dados_clientes |> 
  mutate(
    dia_semana = wday(data_cadastro, label = TRUE, abbr = FALSE)
  )

#d)

dados_clientes |> 
  group_by(mes) |> 
  summarise(cadastro_mes = n())


# 5. Com base na variável horario_atendimento, responda os itens a seguir usando funções
# dos pacotes ‘hms‘ e ‘lubridate‘.
# a) Converta horario_atendimento para o formato de horário.
# b) Extraia a hora, o minuto e o segundo de cada atendimento.
# c) Crie uma coluna chamada ‘periodo‘, classificando os atendimentos em ‘manha‘ e
# ‘tarde‘ ou ‘noite‘.
# d) Faça uma tabela com o valor médio dos clientes por período do dia.


View(dados_clientes)

#a)

dados_clientes <- dados_clientes |> 
  mutate(
    horario_atendimento = as_hms(horario_atendimento)
  )

#b)

dados_clientes <- dados_clientes |> 
  mutate(
    hora = hour(horario_atendimento),
    minuto = minute(horario_atendimento),
    segundo = second(horario_atendimento)
  )

#c)

dados_clientes <- dados_clientes |> 
  mutate(
    periodo = case_when(
      hora >= 6 & hora < 12 ~ "Manhã",
      hora >= 12 & hora < 18 ~ "Tarde",
      hora >= 18 & hora < 24 ~ "Noite",
      TRUE ~ "Madrugada"
    )
  )

#d)

dados_clientes |> 
  group_by(periodo) |> 
  summarise(valor_medio = mean(valor, na.rm = TRUE))


# 6. Integre os conhecimentos dos pacotes estudados para responder os itens a seguir.
# a) Crie uma coluna de data e hora completa, combinando data_cadastro e
# horario_atendimento.
# b) Identifique o cliente com maior valor em cada segmento.
# c) Faça uma tabela com a quantidade de clientes e o valor médio por ‘status‘ e
# ‘periodo‘.
# d) Faça um gráfico do valor médio por segmento, ordenando os segmentos pelo valor
# médio.

View(dados_clientes)

#a)

dados_clientes <- dados_clientes |> 
  mutate(
    data_hora = ymd_hms(str_c(data_cadastro, horario_atendimento, sep = " "))
  )

#b)

dados_clientes |> 
  group_by(segmento) |> 
  slice_max(valor, n = 1)

#c)

dados_clientes |> 
  group_by(status, periodo) |> 
  summarise(
    valor_medio = mean(valor),
    quant_clientes = n()
  )

#d)

dados_clientes |> 
  group_by(segmento) |> 
  summarise(
    valor_medio = mean(valor)
  ) |> 
  ggplot(aes(fct_reorder(segmento, valor_medio),valor_medio)) +
  geom_col()
