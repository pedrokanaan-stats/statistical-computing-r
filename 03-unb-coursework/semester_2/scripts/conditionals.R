library(tidyverse)

# ESTRUTURAS CONDICIONAIS -------------------------------------------------


#SINTAXE

# if (condicao) {
#   # Código executado se condicao == TRUE
# } else if (outra_condicao) {
#   # Código executado se outra_condicao == TRUE
# } else {
#   # Código executado se todas as condições anteriores forem FALSE
# }

#OPERADORES LÓGICOS

##NÃO VETORIZADOS (&&, ||): Avaliam apenas o primeiro elemento do vetor

##VETORIZADOS (&, |): Comparam dois vetores elemento a elemento

##AGREGADORES LÓGICOS:

###All

####all(vetor > 0) retorna TRUE se todos os elementos do vetor forem maiores que 0

###Any

####any(vetor > 0) retorna TRUE se pelo menos um elemento do vetor for maior que 0

#PRECISÃO NUMÉRICA DE PONTO FLUTUANTE

##near(x, y)

#CONDICIONAIS VETORIZADOS

##ifelse(teste, sim, nao): retorna um vetor que recebe o resultado de sim se for TRUE
##e de nao se for FALSE

##if_else(teste, sim, nao): mesma coisa do ifelse, mas os parâmetros precisam ser
##do mesmo tipo de dado

##case_when:

x <- c(-3, 0, 5, Inf)

case_when(
  x < 0 ~ "Negativo",
  x == 0 ~ "Zero",
  x > Inf ~ "Indefinido",
  .default ~ "Positivo"
)

#Crie uma função em R chamada `analisar_notas_turma` que:
#  
# 1. Receba um vetor de notas de alunos (`notas`).
# 2. Valide se a entrada é um vetor numérico e se não está vazia; caso contrário,
#    interrompa o código com `stop()`.
# 3. Valide se há alguma nota inválida (menor que 0 ou maior que 10) usando `any()`.
#    Caso exista, lance uma mensagem de erro `stop()`.
# 4. Verifique se a média da turma foi perfeita (igual a 10.0) utilizando `near()`.
# 5. Retorne a classificação de cada aluno utilizando `case_when()`:
#     Nota < 5.0: `"Reprovado"`
#     Nota >= 5.0 e < 7.0: `"Recuperação"`
#     Nota >= 7.0 e < 9.0: `"Aprovado"`
#     Nota >= 9.0: `"Excelente"`
# 6. Emita um aviso (`warning`) caso todos os alunos tenham sido aprovados/excelentes.
# 7. Retorne uma lista com a média da turma, o vetor com as classificações
#    individuais e uma mensagem de resumo.

analisar_notas_turma <- function(notas){
  
  if (!is.numeric(notas) || length(notas) == 0){
    stop("Erro: Vetor inválido!")
  }
  
  if (any(notas < 0, na.rm = T) || any(notas > 10, na.rm = T)){
    stop("Erro: Vetor de notas inválido!")
  }
  
  if (near(10.0, mean(notas, na.rm = TRUE))){
    return ("Média perfeita!")
  }
  
  desempenho <- case_when(
    notas < 5.0 ~ "Reprovado",
    notas < 7.0 ~ "Recuperação",
    notas < 9.0 ~ "Aprovado",
    .default = "Exelente" 
  )
  
  if (all(desempenho %in% c("Aprovado", "Excelente"))){
    warning("TODOS PASSARAM!")
  }
  
}

turma_a <- c(4.5, 6.0, 7.5, 8.2, 9.5)
analisar_notas_turma(turma_a)

turma_b <- c(7.5, 8.0, 8.2, 9.5, 12)
analisar_notas_turma(turma_b)
