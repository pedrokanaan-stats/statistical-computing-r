library(purrr)
library(tidyverse)

#1

padronizar_min_max <- function(x, remover_na = TRUE){
  if (!is.numeric(x) || length(x) == 0){
    stop("Erro: vetor inválido")
  }
  if (max(x) == min(x)){
    warning("Erro: divisão por 0")
    return (rep(0, length(x)))
  }
  novo_x <- (x - min(x))/(max(x) - min(x))
  
  return(novo_x)
}

padronizar_min_max(1:5)


#2

validar_sensor_temperatura <- function(temp_medida, temp_referencia){
  if (!is.numeric(temp_medida) || !is.numeric(temp_referencia)){
    stop("Erro: entrada inválida")
  }
  case_when(
    near(temp_medida, temp_referencia0) ~ "Calibrado Perfeitamente",
    temp_medida > temp_referencia & temp_medida - temp_medida < 2 ~ "Superaquecimento Leve",
    temp_medida > temp_referencia & temp_medida - temp_referencia >= 2 ~ "Superaquecimento Crítico",
    temp_medida < temp_referencia ~ "Sub-resfriamento"
  )
}


#3

notas <- c(3.5, 5.0, 7.2, 9.8, 6.5, 10.0, 4.0)

if (any(notas < 0 | notas > 10 )){
  stop("Notas fora do intervalo")
}
  
  conceito <- case_when(
    is.na(notas) ~ "Pendente",
    notas < 5 ~ "Insuficiente",
    notas < 7 ~ "Regular",
    notas < 9 ~ "Bom",
    notas < 10 ~ "Excelente"
  )
  
  
#4
  
curso <- list(
  turma_A = list(professor = "Carlos", alunos = c("Ana", "Beto", "Caio"), notas = c(8.5, 9.0, 7.5)),
  turma_B = list(professor = "Mariana", alunos = c("Daniela", "Eduardo"), notas = c(6.0, 10.0))
)

curso[[1]]$notas
curso |> pluck("turma_A", "notas")
curso |> pluck("turma_B", "alunos", 2)


#5

extrair_vetores_numericos <- function(lista_mista){
  
  
}


#6

library(air)
lista_meses <- airquality %>% split(.$Month)

mediana_meses <- lista_meses %>% map_dbl(~ median(.x$Temp,  na.rm = TRUE))

desvio_solar <- lista_meses |> map_lgl(~ sd(.x$Solar.R, na.rm = T) > 80)

resumo_vento <- lista_meses |> map_dfr(~summary(.x$Wind))


#7

compras <- list(c(100, 50, 30), c(200, 500), c(40, 60, 100, 50))
desconto <- c(0.1, 0.2, 0.05)

valor_total <- map2_dbl(compras, desconto, ~sum(.x) * (1 - .y))



# REVISÃO -----------------------------------------------------------------

#1
aluno <- list(
  nome = "Carlos",
  notas = c(7.5, 8.0, 9.5),
  aprovado = TRUE
)

aluno$notas
aluno |> pluck("notas", 1)
aluno[c(2, 3)]


turma <- list(
  matematica = list(
    professor = "Dr. Silva",
    alunos = data.frame(nome = c("Ana", "Beto"),nota = c(9.0, 6.5)) ),
  fisica = list(
    professor = "Dra. Ramos",
    alunos = data.frame(nome = c("Ana", "Caio"), nota = c(8.5, 7.0)) ) 
  )

turma |> pluck("fisica", "alunos", "nota")

mean(turma[["matematica"]][["alunos"]]$nota)


#2

experimentos <- list(
  expA = c(12,15,18),
  expB = c(8, NA, 20),
  expC = c(30, 40)
)

map_dbl(experimentos, ~mean(.x, na.rm = T))

map_lgl(experimentos, ~ any(is.na(.x)))

map_chr(experimentos, ~ class(.x))


#3

lojas_vendas <- list(
  loja_1 = c(100, 200, 150),
  loja_2 = c(300, 400)
)

lojas_metas <- list(
  loja_1 = 130,
  loja_2 = 320
)

vendas <- lojas_vendas |> map_dfr(~data.frame(media = mean(.x, na.rm = T)), .id = "loja")

map2_lgl(lojas_vendas, lojas_metas, ~ (mean(.x, na.rm = T) >= .y))


#4

set.seed(67)
dado = 0
tentativas = 0

while (dado != 6){
  tentativas <- tentativas + 1
  dado = sample(1:6, 1)
}
tentativas


simular_moeda_duplicada <- function(n_sim = 5000, n_lancamentos = 10){
  sucessos <- logical(n_sim)
  
  for (i in 1:n_sim){
    lancamentos <- sample(c("Cara", "Coroa"), n_lancamentos, replace = T)
    caras_seguidas <- any()
  }
}