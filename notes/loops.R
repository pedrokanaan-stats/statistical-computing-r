#Estruturas de repeticao

#for

for (i in 1:10){
  print(i)
}

nomes <- c("Pedro", "Lorena", "Janine")

for (nome in nomes){
  print(nome)
}

for (i in seq(1,10,2)){
  print(i)
}

numeros <- 1:20

for (numero in numeros){
  
  if (numero %% 2 == 0){
    print(numero)
  }
  
}

#while

j <- 0

while (j <= 10){
  print(j)
  j <- j + 1
}

##next

for (numero in numeros){
  
  if (numero %% 2 == 0){
    next
  }
  
  print(numero)
}

##break

x <- 0

while (TRUE) {
  print(x)
  
  x <- x + 1
  
  if (x == 10){
    break
  }
}

#DESAFIO

vendedores <- c("Ana", "Bruno", "Carlos", "Daniela", "Eduardo")
vendas <- c(1200,8000,4500, 10000, 6000)
df <- data.frame(vendedores,vendas)

df$comissao <- NA

calculo_comissao <- function(){
  
  for (i in 1:length(df$comissao)){
  
    if (vendas[i] > 10000){
      
      df$comissao[i] <- 0.12 * vendas[i]
      
    } else if (10000 >= vendas[i] & vendas[i] > 7000){
      
      df$comissao[i] <- 0.1 * vendas[i]
      
    } else if (7000 >= vendas[i] & vendas[i] > 5000){
      
      df$comissao[i] <- 0.07 * vendas[i]
      
    } else{
      
      df$comissao[i] <- 0
      
    }
   
  }
  
  print(df)
}

calculo_comissao()
