#Listas: Estruturas de dados unidimensionais que armazenam elementos de diferentes tipos e tamanhos

##Criacao

vet <- seq(0,100,10)
matriz <- matrix(1:9,nrow=3,byrow=T)
df <- mtcars[1:10,]

lst <- list(vetor = vet,mat = matriz,data_frame = df)

##Acessando elementos

lst[1]
lst$data_frame
lst[[1]]
lst[[1]][4]
lst["mat"]

##Adicionando elementos

lst$novo_elemento <- 5:-1

#DESAFIO

minha_lista <- list(meu_nome="Pedro", minha_idade=19, minha_cidade="Brasilia", c("Python", "C++", "Java"))
minha_lista$meu_hobbie <- "Ler"
minha_lista$meu_hobbie <- NULL
