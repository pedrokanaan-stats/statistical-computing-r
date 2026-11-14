#SINTAXE

# nome_da_funcao <- function(argumento_1, argumento_2 = valor_padrao){
#   
#   corpo da funcao: processamento dos dados
#   
#   return(resultado)
#   
# }

#PRÁTICAS DE NOMEAÇÃO

##Verbos para funções e substantivos para argumentos
###Ex: calcular_media <- function(vetor)

##snake_case

#VALORES PADRÃO

###Ex:
# calcular_media <- funcion(dados, remover_na = FALSE){
#   mean(dados, na.rm = remover_na)
# }

#VALIDAÇÃO DE ENTRADAS

#stop("mensagem")**: Interrompe a execução imediatamente e exibe um erro
#warning("mensagem"): Emite uma mensagem de alerta no console, mas permite que o código continue rodando

#EXERCÍCIO

# Uma folha de papel tem espessura/altura inicial de 0,0001 metro (0,1 mm).
#
# A cada dobra k, sua altura dobra de tamanho:
#   k = 0 dobras --> 0,0001 m
#   k = 1 dobra --> 0,0002 m
#   k = 2 dobras --> 0,0004 m
#   k dobras --> 0,0001 x 2^k m
#
# Precisamos construir uma função em R que
#   Receba o número de dobras k, a altura inicial da folha e a unidade de medida.
#   
#   Valide as entradas com stop() (garantindo que k seja numérico, inteiro e não negativo).
#   
#   Permita escolher a unidade do resultado em metros ("m") ou centímetros ("cm").
#   
#   Retorne a altura final, uma mensagem formatada e a comparação com grandezas reais 
#   (distância Brasília-Goiânia: 203.000m; circunferência da Terra: 40.075.000m;
#   distância até a Lua: $384.400.000$ m).
  
#1
calcular_altura <- function(k, altura_inicial = 0.0001, unidade_de_medida = "m"){
  
  #2
  if (!is.numeric(k)){
    stop("K não numérico")
  }
  
  if (k %% 1 != 0){
    stop("K não é inteiro")
  }
  
  if (k < 0){
    stop("K é negativo")
  }
  
  #3
  if (!unidade_de_medida %in% c("cm", "m")){
    stop("Unidade de medida inválida")
  }
  
  #4
  altura_final <- altura_inicial * 2^k
  
  cat("A altura final, em metros, é", altura_final)
  
}

calcular_altura(2)
