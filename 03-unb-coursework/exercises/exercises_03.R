library(dplyr)
View(iris)

q_1 <- iris %>%
  filter(Species %in% c("versicolor", "virginica")) %>%
  mutate(area_petala = Petal.Length*Petal.Width) %>% 
  mutate(area_sepala = Sepal.Length*Sepal.Width) %>% 
  filter(area_petala > 5) %>% 
  arrange(desc(area_sepala)) %>% 
  select(Species,area_petala, area_sepala) %>% 
  group_by(Species) %>% 
  summarise(media_area_petala = round(mean(area_petala, na.rm = T),2), desvio_area_sepala = round(sd(area_sepala), 2)) %>% 
  mutate(n_observacoes = n()) %>% 
  filter(media_area_petala > 8)
