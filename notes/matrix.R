#Matrizes: Estruturas de dados bidimensionais que armazenam elementos do mesmo tipo

#Matrix(data, nrow, ncol, byrow=FALSE, dimnames=NULL)

matriz <- matrix(c(1:9), 3, 3)
matriz2 <- matrix(c(1:9), 3, 3, byrow = TRUE)

identidade <- matrix(c(1,0,0,0,1,0,0,0,1), 3, 3, byrow = T)

##Nomeando matrizes

colnames(matriz2) <- c("coluna 1", "coluna 2", "coluna 3")
rownames(matriz2) <- c("linha 1", "linha 2", "linha 3")
matriz2

##Acessando elementos

matriz2[2,1]
matriz2[1,]
matriz2[,3]
matriz2[,1:2]

##Manipulacao de matrizes

?rbind
matriz2 <- rbind(matriz2, "linha 4" = c(10,11,12))
matriz2 <- cbind(matriz2, "coluna 4" = c(0,0,0,0))
matriz2

mean(matriz2[1,2])
mean(matriz2[,2])
mean(matriz2[,1:3])


#DESAFIO

gols <- c(
  1,1,1,5,2,2,5,0,1,2,5, #Flamengo
  0,0,1,3,0,1,1,2,0,2,3, #Fluminense
  1,0,1,2,4,1,2,1,0,0,1, #Vasco
  1,2,1,1,2,2,1,0,0,1,0 #Botafogo
)

tabela = matrix(gols,4,11,byrow=T)

rownames(tabela) = c("Flamengo", "Fluminense", "Vasco", "Botafogo")

total_gols = c("Flamengo" = sum(tabela[1,]), 
               "Fluminense" = sum(tabela[2,]), 
               "Vasco" = sum(tabela[3,]),
               "Botafogo" = sum(tabela[3,])
               )
?max

names(which.max(total_gols))
