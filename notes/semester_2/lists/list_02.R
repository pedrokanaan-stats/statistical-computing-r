# 1. Peça ao ChatGPT gerar um texto de 4 parágrafos sobre um tema de sua
# escolha. Copie o texto gerado e salve no objeto “texto” (utilize \n para mudança
# de parágrafo). Em seguida, faça o que se pede utilizando o pacote stringr.
# a) Conte quantas sentenças existem no texto.
# b) Remova todos os sinais de pontuação e quebras de linha (referentes à mudança de parágrafo) do texto.
# c) Separe os parágrafos do texto criado (cada parágrafo ocupa um elemento de
# um vetor). Em seguida, remova espaços em branco do início e fim de cada objeto.
# (encontre no cheatsheet a função que executa essa última tarefa.)
# d) Encontre no texto todas as palavras que contenham mais de 3 caracteres
# e) Considerando as palavras que possuem mais de 3 caracteres, quais são as top
# 6 palavras mais citadas no texto.

texto <- "O R é uma linguagem de programação amplamente utilizada em estatística e análise de dados.
Foi criada por Ross Ihaka e Robert Gentleman na década de 1990.
Hoje, é mantida pela R Foundation e possui uma comunidade global muito ativa.

Uma das maiores vantagens do R é a sua capacidade de produzir gráficos de alta qualidade.
O pacote ggplot2, por exemplo, permite criar visualizações sofisticadas com poucas linhas de código.
Além disso, o R possui milhares de pacotes disponíveis no CRAN.

O ecossistema do R vai muito além da estatística básica. Existem pacotes para aprendizado de máquina,
processamento de linguagem natural, análise de séries temporais e muito mais.
Isso torna o R uma ferramenta versátil para cientistas de dados.

Apesar de suas qualidades, o R também tem desafios. A curva de aprendizado pode ser íngreme para iniciantes.
No entanto, com prática e estudo, é possível dominar a linguagem e aproveitar todo o seu potencial."

#a)

str_count(texto, "\\.\\.\\.|[.?!]")

#b)

str_remove_all(texto, "[.!?\n]")

#c)

str_trim(unlist(str_split(texto, "\n\n")))

#d)

str_count(texto, str_detect(texto, str_length(texto) > 3))

# 2. Carregue o banco de dados imdb.csv que contém informações sobre filmes e
# responda os itens a seguir.
# a) Qual é a proporção de filmes com orçamento igual ou maior do que 10 milhões?
# b) Liste os filmes que apresentam a variável id_filme com mais de 9 caracteres?
# c) Acrescente 1 variável CATEGÓRICA no banco de dados chamada “classificacao_nota” informando o primeiro dígito da nota_imdb.
# d) Escolha o nome de 1 ator do elenco e retorne todos os filmes que este ator
# atuou.


data <- read.csv("/home/pedro/Documents/Programming/r_studies/notes/semester_2/imdb.csv")

View(data)

#a)

data |> 
  summarise(
    prop = mean(orcamento > 10e6, na.rm = TRUE)
  )

#b)

data |> 
  filter(str_length(id_filme) > 9)

#c)

data |> 
  mutate(
    classificacao_nota = str_sub(nota_imdb, 1, 1)
  )

#d)

data |> 
  filter(str_detect(elenco, "Ryan Reynolds"))






