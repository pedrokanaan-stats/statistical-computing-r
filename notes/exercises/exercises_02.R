tripulacao <- data.frame(
  nome = c("Reid", "Victor", "Christina", "Jeremy"),
  agencia = c("NASA", "NASA", "NASA", "CSA"),
  funcao = c("Comandante", "Piloto", "Especialista", "Especialista"),
  stringsAsFactors = FALSE
)
sistemas <- matrix(
  c(1, 1, 0, 1, 0, 1),
  nrow = 2,
  byrow = TRUE
)
info <- list(c(T,F,F), tripulacao, sistemas)

#A - Data Frame

#1. Extraia as linhas 1 e 3.

tripulacao[1:3,]

#2. Extraia a coluna agencia de 2 formas.

tripulacao$agencia
tripulacao[,2]

#3. Extraia as colunas nome e funcao.

tripulacao[,seq(1,3,2)]

#4. Extraia o nome do astronauta da 3ª linha de três formas.

tripulacao$nome[3]
tripulacao[3,1]
tripulacao[3,"nome"]

#5. Mude o nome das variáveis para o inglês.

names(tripulacao) <- c("name", "agency", "function")

#6. Filtre os tripulantes que são da NASA.

tripulacao[tripulacao$agency == "NASA",]

#7. Adicione no data frame a coluna experiencia com os respectivos c(7000, 3000, 5000, 2000).

tripulacao$experiencia <- c(7000,3000,5000,2000)

#8. Qual é a dimensão do novo data frame?

dim(tripulacao)

#9. Filtre os nomes com experiência > 4000.

tripulacao[tripulacao$experiencia > 4000, "name"]

#B - Matriz

#10. Extraia as linhas 2 e 4 referente às colunas 1 e 3.

sistemas[, seq(1,3,2)]

#11. Nomeie as linhas: “Propulsao” e “Navegacao”. E nomeie as colunas: “Canal_A”, “Canal_B”, “Canal_C”.

rownames(sistemas) <- c("Propulsao", "Navegacao")
colnames(sistemas) <- c("Canal_A", "Canal_B" , "Canal_C")

#12. Filtre linhas onde Canal_B == 1.

sistemas[sistemas[,"Canal_B"] == 1,]

#C - Listas

#13. Quantos elementos têm a lista criada? Qual é o comprimento da lista?

length(info)

#14. Extraia o 1º e 3º elementos da lista.

info[seq(1,3,2)]

#15. Extraia o 2º elemento da lista como um data frame.

data.frame(info[2])

#16. Extraia a linha 2 da matriz presente na lista.

info[[3]][2,]

#17. Extraia a coluna nome do 2º elemento da lista.

info[[2]][,"nome"]

#18. Acrescente um 4º elemento na lista contendo um vetor com os números de 1 a 50

info[[4]] <- 1:50
