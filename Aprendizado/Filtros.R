vet = c(6,1,3,6,10,5)
mat = matrix(c(1,2,3,4,5,6,7,8,9), nrow = 3)
mat
df = data.frame(
  nome = c("Jhon", "Paul", "George","Ringo"),
  nascimento = c(1940,1942,1943,1940),
  instrumento = c("guitarra", "baixo", "guitarra", "bateria")
)
df
df$banda = c(T,T,T,T)
df
lst = list(c(1,2), TRUE, c("a","b","c"))
lst

vet[5] #Valor na posição 5
vet[c(1,2)] #Valor na posição 1 e 2

mat[2,3] #Linha e coluna
mat[c(1,3),c(1,3)] #preenche a linha primeiro

df[2,]
df[,3]
df[2,3]
df[c(2,4),]
df[c(2,4),c(2,3)]
df[c(2,4),3]
df[2:4,1]
df[1:2]

lst[c(1,2)]
lst[1:2]
lst[[1]][2]

mat[2]
df[2]   

df[1,1]
df[1,"nome"]
df[1,c(T,F,F)]
df$nascimento
