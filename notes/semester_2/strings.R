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
inscricoes_evento_original <- inscricoes_evento
View(inscricoes_evento_original)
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

View(inscricoes_evento)

#a)

?str_pad

inscricoes_evento <- inscricoes_evento |> 
  mutate(
    id = str_pad(id, 3, "left", 0)
  )

#b)

inscricoes_evento <- inscricoes_evento |> 
  mutate(
    curso = str_sub(str_to_upper(str_trim(curso)), 1, 3)
  )

#c)

inscricoes_evento <- inscricoes_evento |> 
  mutate(
    codigo = str_c(curso, id, sep = "-")
  )

#d)

inscricoes_evento <- inscricoes_evento |> 
  mutate(
    certificado = str_c("Certificamos que ", nomes_limpos, ", do curso ",
                        curso, " participou do evento. Código de autenticação: ", codigo, sep = "")
  )

#e)

inscricoes_evento |> 
  pull(codigo) |> 
  str_flatten(collapse = ";")

#' 3. Detectando padrões: âncoras e filtros
#' Os certificados estão prontos. Agora a coordenação quer saber quantos participantes são alunos
#' da universidade, porque para esses o evento vale horas complementares — e eles precisam receber um formulário extra.
#' O jeito de identificar é o e-mail: alunos usam o domínio institucional
#' @aluno.unb.br; os demais se inscreveram com e-mail pessoal.
#' a) Conte quantos participantes têm e-mail institucional, isto é, cujo endereço termina em
#' "@aluno.unb.br".
#' b) A secretaria conferiu a lista na mão e afirma que existe um aluno a mais do que o seu código
#' encontrou. Descubra quem ficou de fora e por quê — o padrão está correto, o problema é
#' outro. Depois corrija e reconte.
#' c) Várias pessoas digitaram o domínio em maiúsculas. Conte quantos participantes usam Gmail,
#' independentemente da caixa. Compare com a contagem sem esse cuidado: quantos você
#' perderia?
#'   d) Em vez do vetor lógico, devolva diretamente o subconjunto dos e-mails institucionais — é
#' essa lista que vai receber o formulário de horas complementares.
#' e) Devolva agora os e-mails que não são institucionais, usando um único argumento da mesma
#' função (sem !).
#' 

View(inscricoes_evento)
#a)

inscricoes_evento |> 
  summarise(tot_participantes_unb = sum(str_detect(email, "@aluno\\.unb\\.br")))

#b)

inscricoes_evento <- inscricoes_evento |> 
  mutate(
    email = str_trim(str_to_lower(email))
  )

# 4. Extrair por padrão ou extrair por posição?
# A coordenação quer um relatório simples: quantos participantes vieram de cada provedor de e-
# -mail, e em que mês cada um se inscreveu. Parece trivial, mas nada na planilha está no formato
# que você precisa — o provedor está grudado no nome de usuário, e a data foi digitada de três
# maneiras diferentes.
# a) Descubra em que posição está o "@" de cada e-mail. Ele está sempre no mesmo lugar?
# b) Usando essas posições, separe cada endereço em duas partes: o nome de usuário (antes do
# "@") e o domínio (depois dele).
# c) Faça a mesma separação usando um padrão, sem calcular posição nenhuma.
# d) Quantos domínios diferentes existem na planilha? Confira a lista que você obteve — o número
# que o R devolve na primeira tentativa não é o número real de provedores. Explique a diferença
# e corrija

View(inscricoes_evento)

#a)

inscricoes_evento |> 
  mutate(
    posicao = str_locate(email, pattern = "@")
  ) |> 
  select(email, posicao)

#b)

inscricoes_evento <- inscricoes_evento |> 
  mutate(
    posicao = str_locate(email, pattern = "@") [,1],
    nome_usuario = str_sub(email, 1, posicao - 1),
    dominio = str_sub(email, posicao + 1, -1)
  )

#c)

inscricoes_evento <- inscricoes_evento |> 
  separate_wider_delim(
    email,
    delim = "@",
    names = c("usuario", "dominio"),
    cols_remove = FALSE
  )

#d)

inscricoes_evento |> 
  distinct(dominio)

respostas <- c(
  "O curso foi otimo, aprendi muito sobre analise de dados e quero fazer outro curso assim.",
  "Gostei do percurso das oficinas. O curso de estatistica foi o melhor!",
  "Achei o curso curto. Faltou tempo para praticar analise de dados.",
  "Otima organizacao. O percurso entre as salas era confuso, mas o curso valeu a pena.",
  "Quero parabenizar a equipe. Curso excelente; volto no proximo ano!"
)

#5
# a) Quantas vezes a palavra "curso" aparece nas respostas, ignorando maiúsculas e minúsculas?
# b) Refaça a contagem considerando apenas "curso" como palavra inteira. O número caiu:
# identifique as duas ocorrências que estavam sendo contadas indevidamente.
# c) A coordenação quer trocar "curso" por "oficina" nas citações. Faça a substituição e leia o
# resultado da segunda resposta em voz alta. Conserte.
# d) Extraia todas as palavras que começam com vogal.
# e) Quantas frases existem no conjunto de respostas? Compare o resultado usando como separador
# apenas o ponto e usando o conjunto ., ! e ?.


#a)

sum(str_count(respostas, "curso|Curso|CURSO"))

#b)

sum(str_count(respostas, "\\bcurso\\b"))

#c)

str_replace_all(respostas, "\\bcurso\\b", "oficina")

#d)

str_extract_all(respostas, regex("\\b[aeiouáéíóú]\\w*", ignore_case = TRUE))

#e)

sum(str_count(respostas, "[.!?]"))
