airquality
?airquality

#1. Altere o nome de todas as variáveis do banco de dados para o português.

names(airquality) <- c("Ozonio", "Radiacao solar", "Vento", "Temperatura", "Mes", "Dia")

#2. Extraia o conteúdo da linha 20.

airquality[20,]

#3. Substitua no banco de dados airquality o conteúdo da seguinte célula por NA 
#(célula: interseção entre a linha 20 e a coluna com informações sobre o vento).

airquality[20, 3] <- NA

#4. Considerando inclusive a operação realizada na questão 3, calcule o vento médio do banco de dados.
#(Leia o help da função mean para retornar um valor numérico)

mean(airquality$Vento, na.rm = TRUE)

#5. Crie uma nova coluna no banco de dados indicando se a temperatura do dia foi maior 
#(retornando TRUE) ou menor ou igual (retornando FALSE) a 75 graus F

airquality$Verificador <- airquality$Temperatura > 75

#6. Crie um novo banco de dados contendo apenas as informações (todas as colunas) dos dias cujas
#temperaturas foram superiores ao valor definido na questão 5.

new_airquality <- airquality[airquality$Verificador == TRUE,]

#7. Transforme o banco de dados da questão 6 em uma matriz e explique porque a coluna criada na questão
#5 foi alterada.

new_airquality_matrix <- as.matrix(new_airquality)

#8. Qual é a dimensão da matriz criada na questão 7?

dim(new_airquality_matrix)
