vet = c(1, 2, 3, 4, 5) #Cria um vetor
vet

vet2 = 1:10
vet2

vet + 5

vet*5

vet*vet


mat = matrix(c(1, 2, 3, 4, 5, 6,7,8,9), nrow = 3, byrow = TRUE) #Cria uma matriz
mat
t(mat) #Transposta
solve(mat) #Inversa

matriz_i = matrix(c(1,0,0,0,1,0,0,0,1), 3) #O último parâmetro byrow é FALSE por default, primeiro são preenchidas as colunas
matriz_i
solve(matriz_i)
?matrix
