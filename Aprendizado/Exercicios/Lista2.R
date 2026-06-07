# Base de dados

tripulacao = data.frame (
  nome = c("Reid", "Victor", "Christina", "Jeremy"),
  agencia = c("NASA", "NASA", "NASA", "NASA"),
  funcao = c("Comandante", "Piloto", "Especialista", "Especialista"),
  stringsAsFactors = FALSE
)

sistemas = matrix(
  c(1,1,0,1,0,1),
  nrow = 2,
  byrow = T
)

info = list(c(T,F,F),tripulacao,sistemas)

#A

#1
tripulacao[c(1,3)]

#2
tripulacao$agencia
tripulacao[,2]

#3
tripulacao[,c(1,3)]

#4
tripulacao$nome[3]
tripulacao[3,1]
tripulacao[-c(1,2,4),1]

#5
names(tripulacao) = c("name", "agency", "function")
tripulacao

#6
tripulacao[tripulacao$agency == "NASA",1]

#7
tripulacao$experiencia = c(7000,3000,5000,2000)
tripulacao

#8
dim(tripulacao)

#9
tripulacao[tripulacao$experiencia>4000,1]

#B

#10
sistemas[c(1,2),c(1,3)]

#11
rownames(sistemas) = c("Propulsao","Navegacao")
colnames(sistemas) = c("Canal_A", "Canal_B", "Canal_C")

#12
sistemas[sistemas[,"Canal_B"] == 1,]

#C

#13
length(info)

#14
info[c(1,3)]

#15
data.frame(info[2])

#16
info[[2]][2,]

#17
info[[2]][2,1]

#18
append(info, 1:50)
