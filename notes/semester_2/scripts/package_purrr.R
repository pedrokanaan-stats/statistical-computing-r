# PURRR -------------------------------------------------------------------
install.packages("purrr")
library(purrr)
library(air)

#Função MAP: Aplica funções a cada elemento de uma lista

##map(lista/vetor/dataframe, funcao, ...)

banco <- airquality %>% split(.$Month)

sol <- banco %>% pluck("6", "Solar.R")

sol_ano <- banco |> map("Solar.R")

sol_media <-  sol_ano |> map_dbl( mean, na.rm = TRUE)
