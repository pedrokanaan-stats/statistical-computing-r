#Vetores: Estrutura de dados unidimensional que armazena elementos de um mesmo tipo

vet = c(1:10)
vet

?seq
vet2 = seq(1,10,2)
vet2

vet3 = c(T,2)

vet4 = c(T,F,"b", 67)

##Nomeando vetores com funcao names

names(vet4) = c("um","dois","tres","quatro")
names(vet3) = c("logico")

##Operacoes

vet5 <- 1:5
vet6 <- 10:14
vet5+vet6

vet5*10

sum(vet5)

vet5 <= vet6
vet5 <7

##Resumo descritivo

?summary

summary(vet5)
summary(vet4)

##Acessando elementos

vet5[2]
vet5[[2]]

##Manipulacao de vetores

vet5[2] <- 19
vet5[6] <- 67

#DESAFIO

estoque <- c(12,16,28,8,18)
produtos <- c("Notebook", "Smatphone", "Tablet", "Fone de ouvido", "Carregador")
names(estoque) <- produtos

verificador_estoque <- function(limite_minimo = 15){
  total_estoque <- sum(estoque)
  estoque_insuficiente = estoque < limite_minimo
  names(estoque[estoque_insuficiente])
}

verificador_estoque()
