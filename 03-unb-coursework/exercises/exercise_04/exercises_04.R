#Contexto: Uma empresa vende mouse, ssd e placas de vídeo e teve uma queda de faturamento.

#Objetivos: Descobrir QUANDO ocorreu; Entender O QUE aconteceu; Levantar HIPÓTESES.


# Carregamento de pacotes -------------------------------------------------

library(dplyr)
library(ggplot2)
install.packages("readr")
library(readr)


# Importação dos dados ----------------------------------------------------

vendas_empresa <- read_csv("vendas_hashtech.csv")

View(vendas_empresa)

# Faturamento mensal ------------------------------------------------------

View(vendas_mensal)

vendas_mensal <- vendas_empresa %>% 
  mutate(mes = substr(data,1,7)) %>% #Pega até determinada posicao da string
  group_by(mes) %>% 
  summarise(faturamento_total = sum(faturamento))

# Gráfico -----------------------------------------------------------------

ggplot(vendas_mensal, aes(mes, faturamento_total, group = 1)) +
  geom_line(size = 1.2) +
  geom_point(size = 2.5, color = "red") +
  labs(
    title = "faturamento mensal",
    x = "mês",
    y = "faturamento"
  ) +
  theme_light()

# Faturamento por produto -------------------------------------------------

View(vendas_produtos)

vendas_produtos <- vendas_empresa %>% 
  mutate(mes = substr(data,1,7)) %>% #Pega até determinada posicao da string
  group_by(mes, produto) %>% 
  summarise(faturamento_total = sum(faturamento))

# Gráfico -----------------------------------------------------------------

ggplot(vendas_produtos, aes(mes, faturamento_total, fill = produto)) +
  geom_col(position = "dodge") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  scale_y_continuous(labels = function(x) format(x, scientific = FALSE))


# Preço médio mensal ------------------------------------------------------

View(preco_medio)

preco_medio <- vendas_empresa %>% 
  mutate(mes = substr(data,1,7)) %>% 
  group_by(mes, produto) %>% 
  summarise(preco_medio_mensal = mean(preco_unitario))

# Gráfico -----------------------------------------------------------------

ggplot(preco_medio, aes(mes, preco_medio_mensal, color = produto, group = produto)) +
  geom_line(size = 1.5)
