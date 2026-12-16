#1

airquality
View(airquality)
library(tidyverse)
?airquality

# a) Altere os nomes das colunas do conjunto de dados airquality para português no estilo camelCase
# (pesquise), transforme a temperatura de ºF para ºC (com duas casas decimais), salve em um novo
# dataframe (dfQualidadeAr). Dica: na hora de fazer a transformação na temperatura, use a composição
# da função round com a operação para transformar ºF em ºC.

dfQualidadeAr = airquality %>%
  rename(
    ozonio = Ozone,
    radiacaoSolar = Solar.R,
    vento = Wind,
    temperatura = Temp,
    mes = Month,
    dia = Day
  ) %>% 
  mutate(
    temperatura = round((temperatura - 32) * 5 / 9, 2)
  )

View(dfQualidadeAr)

# b) Escolha o tipo de gráfico adequado para indicar a relação entre vento e ozônio. Em seguida faça dois
# gráficos diferentes com os ajustes indicados em b.1 e b.2 a seguir.
# b.1) Atribua cores diferentes para cada mês e utilize o size para alterar o tamanho dos pontos de
# acordo com a temperatura.
# b.2) Use facet_wrap para criar painéis separados para cada mês e utilize o size para alterar o tamanho
# dos pontos de acordo com a temperatura.
# b.3) O que causa a mensagem de aviso (Warning) que aparece no console?

#Gráfico de dispersão

?facet_wrap

ggplot(dfQualidadeAr, aes(ozonio, vento, color = mes)) +
  geom_point(na.rm = TRUE) +
  facet_wrap(~mes)

# c) Altere os nomes das colunas do conjunto de dados iris para português no estilo snake_case, salve em
# um novo dataframe (df_iris_modificado).

iris
View(df_iris_modificado)

df_iris_modificado = iris %>% 
  rename(
    comprimento_sepala = Sepal.Length,
    largura_sepala = Sepal.Width,
    comprimento_petala = Petal.Length,
    largura_petala = Petal.Width,
    especies = Species
  )

# d) Escolha o tipo de gráfico adequado para indicar a distribuição do tamanho da pétala por espécie no
# banco iris. Em seguida faça dois gráficos diferentes com os ajustes indicados em d.1 e d.2 a seguir.
# d.1) Atribua cores diferentes para cada espécie.
# d.2) Separe em um facet_wrap para cada espécie, com os três na mesma linha.
# d.3) Qual a melhor visualização?

#Boxplot

?boxplot

ggplot(df_iris_modificado, aes(x = especies, y = comprimento_petala, fill = especies)) +
  geom_boxplot() +
  scale_fill_manual(values = c("brown", "pink", "blue")) +
  guides(
    fill = "none"
  ) +
  facet_wrap(~especies)

#Barras

ggplot(df_iris_modificado, aes(especies, comprimento_petala, fill = especies)) +
  geom_col() + 
  facet_wrap(~especies)

#2

# a) Crie um boxplot para visualizar a distribuição da Temp (temperatura) para cada Month (mês) no
# conjunto de dados airquality.
# b) Na questão 2.a), os meses aparecem no gráfico em ordem numérica. Utilizando o banco criado na
# questão 1.a) (dfQualidadeAr), use a função reorder para ordenar os boxplots pela temperatura
# mediana. Consulte o help(reorder).
# c) Melhore o gráfico criado na questão 2.b), altere o título do eixo x e adicione um título e subtítulo no
# gráfico. Consulte o help(labs).

ggplot(dfQualidadeAr, aes(x = reorder(as.factor(mes), temperatura, FUN = median), y = temperatura, fill = mes)) +
  geom_boxplot() +
  labs(
    title = "Mês X Temperatura",
    x = "Mês",
    y = "Temperatura"
  )
