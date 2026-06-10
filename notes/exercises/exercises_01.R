#1

#a) Construa um vetor com os 8 primeiros dígitos da sua matrícula (incluindo o ano);

matricula <- c(2,6,1,0,2,2,9,7,7)

#2

#a) Crie uma sequência com os números de 1 a 40, salve em um vetor com o nome de x.

x <- 1:40

#b)Crie outra sequência com os números pares de 1 a 40, seguido dos números ímpares de 1 a 40, 
#salve em um vetor com o nome de y.

y <- seq(2,40,2)

#c)Crie um data frame cuja primeira coluna é o vetor x (nomeie essa coluna de x) e cuja segunda coluna é
#o vetor y (nomeie essa coluna de y).

numeros <- data.frame(x = x,y = y)

#d)Considere que cada par ordenado (x1, y1) são as coordenadas de um ponto no R2. 
#Verifique se cada ponto está dentro do círculo de raio 30 (retornando TRUE) ou 
#fora do círculo (retornando FALSE).

numeros$dentro_do_circulo <- ((numeros$x)**2 + (numeros$y)**2 ) <= 900

#3

#a)Crie o vetor a seguir com 1 observação faltante (NA): x = 10, 20, 30, NA.

vet <- c(10,20,30,NA)

#b)Calcule a média do vetor e explique o resultado obtido.

mean(vet)

#c)Leia o help da função mean e corrija o resultado da letra b) para ser numérico.

?mean

mean(vet, na.rm = TRUE)
