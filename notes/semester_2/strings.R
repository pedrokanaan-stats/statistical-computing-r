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


#LIST

inscricoes_evento <- read.csv("~/Documents/Programming/r_studies/notes/semester_2/inscricoes_evento.csv")
View(inscricoes_evento)
# 1. Limpeza e padronização de nomes
# Você ajudou a organizar um evento de extensão e agora precisa emitir os certificados de participação. 
#A inscrição foi feita por um formulário online, e cada pessoa digitou o próprio nome como
# quis: alguns em caixa alta, outros tudo em minúsculo, vários com espaços sobrando no início, no
# fim ou entre os sobrenomes. O nome sai impresso no certificado exatamente como está no cadastro
# — então, antes de gerar qualquer coisa, esse vetor precisa ser arrumado.
# a) Crie o vetor nomes_limpos, sem espaços no início e no fim e sem espaços duplicados no meio
# dos nomes.
# b) Padronize nomes_limpos de modo que cada palavra comece com letra maiúscula.
# c) A caixa de texto para o nome do participante no certificado do evento imprime no máximo
# 15 caracteres. Quantos caracteres tem cada nome padronizado, e quais deles estouram esse
# limite?
# d) Olhe agora os nomes de Igor e de Camila. A padronização do item (b) resolveu esses dois
# casos? Corrija as partículas (de, do, da) para que voltem a ficar em minúsculas, como manda
# a norma para nomes próprios.


#a)

inscricoes_evento <- inscricoes_evento |> 
  mutate(
    nomes_limpos = str_squish(str_to_title(nome))
  )

#c)

inscricoes_evento |> 
  mutate(
    tamanho_nome = str_length(nomes_limpos),
    estoura_limite = tamanho_nome > 15
  ) |> 
  select(nomes_limpos, tamanho_nome, estoura_limite) |> 
  filter(estoura_limite)

#d)

inscricoes_evento <- inscricoes_evento |> 
  mutate(
    nomes_limpos = str_replace_all(nomes_limpos, c(
      "De" = "de",
      "Do" = "do",
      "Da" = "da",
      "Dos" = "dos",
      "Das" = "das")
    )
  )


# 2. Construindo strings, e não apenas extraindo
# Os nomes já estão limpos. Agora a secretaria precisa emitir os certificados de verdade, e cada um
# leva um código de autenticação único, que o participante digita no site do evento para confirmar
# que o documento é legítimo. O formato combinado é SIGLA-NNN: as três primeiras letras do curso
# em maiúsculas, um hífen, e o número de inscrição com três dígitos.
# a) A coluna id vai de 1 a 35. Transforme-a em texto com três dígitos, completando com zeros
# à esquerda: "001", "002", …, "035".
# b) Monte a sigla de cada curso: as três primeiras letras, em maiúsculas. Atenção: a coluna curso
# também veio bagunçada. Se você não arrumar antes, " nutrição" vai gerar uma sigla errada.
# c) Combine os dois resultados anteriores na variável codigo, no formato "NUT-001", "EST-007", e
# assim por diante.
# d) Gere o texto de cada certificado, no formato: "Certificamos que Ana Beatriz, do curso de
# Nutrição, participou do evento. Código de autenticação: NUT-001."
# e) A coordenação pediu todos os códigos emitidos em um único campo de texto, separados por
# "; ". Produza essa string.
