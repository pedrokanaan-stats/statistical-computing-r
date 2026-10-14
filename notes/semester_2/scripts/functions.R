somar <- function(a, b){
  a + b
}

somar(1,2)


library(tidyverse)
library(lubridate)

horario_agora = now()

greet <- function(horario){
  if (am(horario)){
    "Good Morning"
  }
  if (pm(horario)){
    "Good evening"
  }
}

greet(horario_agora)
