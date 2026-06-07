#1

#a

vet = c(2,6,1,0,2,2,9,7)

#b

mat = matrix(vet,2)
mat

#2

#a

x = 1:40
x

#b

par = seq(2,40,2)
impar = seq(1,40,2)
y = c(par,impar)
y

#c

df = data.frame(x = x, y = y)
df

#d

df$dentro = (df$x^2 + df$y^2) <= 900
df

#3

#a

x = c(10,20,30,NA)
x

#b

mean(x,na.rm = T)
