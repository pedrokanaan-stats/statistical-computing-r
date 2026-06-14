#1

#a) Altere os nomes das colunas do conjunto de dados airquality para português no estilo camelCase
#(pesquise), transforme a temperatura de ºF para ºC (com duas casas decimais), salve em um novo
#dataframe (dfQualidadeAr). Dica: na hora de fazer a transformação na temperatura, use a composição
#da função round com a operação para transformar ºF em ºC.

library(tidyverse)

View(airquality)

dfQualidadeAr <- airquality %>%
  rename(ozonio = Ozone,
         radiacaoSolar = Solar.R,
         vento = Wind,
         temperatura = Temp,
         mes = Month,
         dia = Day) %>% 
  mutate(temperatura = round((temperatura - 32)*5/9, 2), mes = as.factor(mes))

#b) Escolha o tipo de gráfico adequado para indicar a relação entre vento e ozônio.
#Em seguida faça dois gráficos diferentes com os ajustes indicados em b.1 e b.2 a seguir.

View(dfQualidadeAr)
?airquality  

##Gráfico de dispersão

ggplot(dfQualidadeAr, aes(x = vento, y = ozonio, color = mes, size = temperatura))+
  geom_point() +
  facet_wrap(~mes) +
  theme_minimal()

#c) Altere os nomes das colunas do conjunto de dados iris para português no estilo snake_case,
#salve em um novo dataframe (df_iris_modificado).

View(iris)

df_iris_modificado <- iris %>% 
  rename(
    comprimento_sepala = Sepal.Length,
    largura_sepala = Sepal.Width,
    comprimento_petala = Petal.Length, 
    largura_petala = Petal.Width,
    especie = Species
  )

class(df_iris_modificado$especie)

#d) Escolha o tipo de gráfico adequado para indicar a distribuição do tamanho da pétala por espécie no
#banco iris. Em seguida faça dois gráficos diferentes com os ajustes indicados em d.1 e d.2 a seguir.
#d.1) Atribua cores diferentes para cada espécie.
#d.2) Separe em um facet_wrap para cada espécie, com os três na mesma linha.
#d.3) Qual a melhor visualização?

ggplot(df_iris_modificado, aes(x = especie, y = comprimento_petala, fill = especie)) +
  geom_boxplot() +
  geom_jitter() +
  facet_wrap(~especie, ncol = 3)
  