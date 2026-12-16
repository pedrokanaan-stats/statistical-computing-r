#Data Frame: Estrutura de dados bidimensional que armazena dados de diferentes tipos

View(mtcars)

##Funcoes uteis

head(mtcars) #6 primeiras linhas
tail(mtcars) #6 ultimas linhas
str(mtcars) #estrutura
names(mtcars) #nomes das colunas
summary(mtcars) #resumo estatistico

##Criacao

dados <- data.frame(alunos = c("Pedro", "Lorena", "Janine"), notas = c(10,10,10), aprovado = c(T,T,T))
View(dados)

##Acessando elementos

dados[,1]
dados$alunos
dados[2,2]
print("oi")

##Adicionando colunas

sexo <- c("M","F", "M")
dados$sexo <- sexo

#DESAFIO

produto <- c("Camiseta", "Calca", "Tenis", "Bone", "Mochila")
preco <- c(50,120,250,35,180)
quantidade <- c(20,10,5,15,7)

vendas <- data.frame(produto,preco,quantidade)
vendas$total_vendido <- preco*quantidade

analise_de_vendas <- function(){
  
  maior_receita <- vendas[which.max(vendas$total_vendido),1]
  maior_quant <- vendas[which.max(vendas$quantidade), 1]
  total_arrecadado <- sum(vendas$total_vendido)
  
  cat(maior_receita, "foi o produto que gerou a maior receita de ", 
      vendas[which.max(vendas$total_vendido),4], " reais\n")
  
  cat(maior_quant, "foi o produto mais vendido\n")
  
  cat("O total arrecadado foi de ", total_arrecadado, " reais")
  
}

analise_de_vendas()
