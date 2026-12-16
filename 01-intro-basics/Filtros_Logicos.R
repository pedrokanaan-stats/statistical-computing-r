1<3
1>3
c(1,2,3,4,5)>3

1 %in% c(1,2,3,4,5)

c(1,2,1) > c(1,3,4) | 4 < 5
1 > 2 | 2 > 3

3 > c(1,2) & 1 < 2

xor(1<3, 1<c(2,0)) #Só um deve ser verdadeiro para ser T

any(T,F,F) #Pelo menos um TRUE

all(T,T,F) #Todos TRUE

w = c(-1,0,1)
all(w>0)

x = c(5,15)
all(10 < x & x< 20)
