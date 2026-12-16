# 1. Carregue o conjunto de dados heart.csv (disponível no Teams) utilizando a função read.csv (ajuste
# o ambiente de trabalho setwd), e apresente as 6 primeiras linhas do banco de dados.

heart <- read.csv("Documents/Programming/R/Aprendizado/Exercicios/heart.csv")

head(heart, 6)

# 2. Atribua o tipo factor para a variável sex com níveis F e M. Você pode alterar os níveis da variável por
# meio do comando levels. Consulte o help para mais detalhes.

heart <- heart %>% 
  mutate(
    sex = factor(
      sex,
      levels = c(0,1),
      labels = c("F", "M")
    )
  )

# 3. Faça um gráfico de dispersão da idade versus colesterol. Faça isso separando as cores por sexo. O que
# você conclui desse gráfico?

ggplot(heart, aes(x = age, y = chol, color = sex)) +
  geom_point() +
  labs(
    title = "Sexo X Colesterol",
    color = "Sexo",
    x = "Idade",
    y = "Colesterol"
  )

# 4. Aperfeiçoe o gráfico do Exercício 3 incluindo título e melhorando o rótulo dos eixos e da legenda

# 5. Calcule a média e o desvio padrão do colesterol por sexo (filtre os dados utilizando as técnicas estudadas
# em sala). As medidas corroboram sua análise gráfica realizada no Exercício 4? Reflita sobre o porquê
# desse resultado.


medidas_resumo <- heart %>% 
  group_by(sex) %>% 
  summarise(media = mean(chol), desvio_padrao = sd(chol))

# 6. Faça um boxplot para cada categoria do sexo contra o colesterol (ordenando as “caixas” por mediana
# em ordem crescente). O que vê agora?

ggplot(heart, aes(x = reorder(sex, chol, FUN = median), y = chol, fill = sex)) +
  geom_boxplot() +
  scale_fill_manual(values = c("purple", "red"))

# 7. Crie um novo banco de dados, heart_less_50 contendo apenas indivíduos com menos de 50 anos e
# refaça o boxplot do Exercício 6 para esse banco de dados. Algo mudou?

heart_less_50 <- heart %>% 
  filter(
    age < 50
  )

ggplot(heart_less_50, aes(x = reorder(sex, chol, fun = median), y = chol, fill = sex)) +
  geom_boxplot() +
  scale_fill_manual(values = c("purple", "red"))

# 8. Faça um gráfico da variável cp segmentado por sexo. O que você observa?

heart <- heart %>% 
  mutate(
    cp = factor(
      cp,
      levels = c(0,1,2,3),
      labels = c("typical", "asymptotic", "nonanginal", "nontypical")
    )
  )
    
ggplot(heart, aes(x= cp, fill = sex)) +
  geom_bar(position = "fill") +
  scale_y_continuous(labels = scales::percent)

# 9. Refaça o gráfico do Exercício 8 com barras na mesma altura (por frequência relativa). O que você vê
# agora?

# 10. Faça um histograma da taxa máxima de batimentos cardíacos (thalach) separado por sexo, em quadros
# diferentes. O que você vê?

?geom_histogram
  
ggplot(heart, aes(x = thalach)) +
  geom_histogram() +
  facet_wrap(~sex)


# 11. Faça um histograma (tipo densidade) da taxa máxima de batimentos cardíacos (thalach) separado por
# sexo em quadros diferentes com a linha da densidade na cor cinza junto ao histograma. Por quê as
# alturas relativas mudaram? Como você interpreta os gráficos agora

ggplot(heart, aes(thalach)) +
  geom_histogram(aes(y = after_stat(density))) +
  geom_density(color = "gray") +
  facet_wrap(~sex)
