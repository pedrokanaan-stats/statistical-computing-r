#Numeric

5
3.45
class(exp(1))

#Character

"Hello, World!"
paste("Hello", "World")
nchar("Hello")

#Logical

3<4

#Factor - variável categórica

nfac = c("F", "M", "F")
class(nfac)

n2fac = c(1,2,3)
class(n2fac)

n3fac = factor(c("Hello", 10, TRUE))
n3fac
class(n3fac)
