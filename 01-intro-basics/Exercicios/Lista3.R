data(airquality)

airquality

#1
names(airquality) = c("Ozonio", "Radiacao Solar", "vento", "Temperatura", "Mes", "Dia")

#2
airquality[20,]

#3
airquality[20,3] = NA

#4
mean(airquality[,3], na.rm = TRUE)

#5
airquality$temp = airquality$Temperatura > 75

#6
newdatabase = data.frame(airquality[airquality$temp == T, ])
newdatabase

#7
matdatabase = data.matrix(newdatabase)
matdatabase

#8
dim(matdatabase)
