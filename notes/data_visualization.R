install.packages("ggplot2")
install.packages("dplyr")
install.packages("palmerpenguins")

library(ggplot2)
library(dplyr)
library(palmerpenguins)

#Conhecendo os dados

View(penguins)
?penguins

#ggplot2

##ggplot(data, mapping = aes(x=,y=, color/colour=cor pontos/linhas, 
   #fill=cor preenchimento, size=tamanho, shape=forma do ponto,
  #alpha=transparencia, label = texto rotulo)) +

  #geom_funcao(data,mapping, position, na.rm, show.legend, inherit.aes) +

  #scale_x/y_continuous/log10/reverse/discrete +

  #scale_color_manual(values = c("cores")) +

  #labs( title, subtitle, fonte, x, y, color=legenda, size) +

  #theme +

  #facet_wrap/grid +

  #guides

##Grafico de dispersao (quantXquant)

?geom_point

ggplot(penguins, mapping = aes(x = bill_length_mm, y = bill_depth_mm, color = species)) +
  
  geom_point(size = 2, alpha = 0.7) +
  
  scale_color_manual(values = c("black", "purple", "red")) +
  
  labs(
    
    title = "Bico: Comprimento x Profundidade",
    x = "Comprimento (mm)",
    y = "Profundidade (mm)",
    color = NULL
  ) +
  
  theme_minimal()
  
##Gráfico boxplot (quant) ou (quantiXquali)
  
ggplot(penguins, aes(species, body_mass_g, fill = species)) +
  
  geom_boxplot() +
  
  scale_fill_manual(values = c("purple", "pink", "green")) +
  
  labs(
    
    title = "Distribuição da massa corporal dos pinguins",
    x = "Espécies",
    y = "Massa Corporal (g)",
    
  ) +
  
  guides(fill = F) + 
  
  theme_minimal()

#DESAFIO

pingunis_por_ilha <- penguins %>% 
  group_by(ilha = island) %>% 
  summarise(total = n())

ggplot(pinguis_por_ilha, aes(ilha, total, fill = ilha)) +
  geom_col(width = 0.5) +
  guides(fill = FALSE) +
  scale_fill_manual(values = c("pink", "black", "purple")) +
  labs(
    title = "Pinguins: ilha X total"
  ) +
  theme_light()
