#Funcao: Bloco de codigo que executa determinada tarefa

##args: mostra os argumentos de determinada funcao

args(print)
args(sample)

##sample: Embaralha

sample(1:10)
sample(1:10, replace = T)
sample(1:10, size = 3, replace = TRUE)

dado <- 1:6
sample(dado, size = 3, replace = TRUE, prob = c(0.1,0.1,0.5,0.1,0.2,0))

##Sum: Soma

sum(dado)

##Body: Mostra o corpo de uma funcao

body(args)
body(sum)
body(sample)

#Funcao personalizada

jogar_dados <- function(dado = 1:6) {
  dados <- sample(dado, size = 3, replace = TRUE)
  dados
  sum(dados)
}

jogar_dados()

#DESAFIO

sortear <- function(sorteio = 1:5){
  numero_escolhido <- sample(sorteio, size = 1, prob = c(1,1,0,1,1))
  numero_escolhido
}

sortear()
