#=========================================
#INSTALAÇÃO DO PACOTE E LEITURA DE IMAGENS
#=========================================

#Install.packages("magick")
library(magick)

gengar <- image_read("apresentacao/imagens_apresentacao/gengar.webp")

image_info(gengar)

gengar_cinza <- image_convert(gengar, type = "bilevel")



#==============================
#SALVANDO E CONVERTENDO IMAGENS
#==============================







#==============================
#MANIPULANDO MÚLTIPLAS IMAGENS
#==============================

# imagem_gastly <- image_read("apresentacao/imagens_apresentacao/gastly.jpeg")
# imagem_haunter <- image_read("apresentacao/imagens_apresentacao/haunter.png")





#==========================
#TRANSFORMAÇÕES GEOMÉTRICAS
#==========================

library(magick)
#resize

#salvamos a imagem em um objeto
mario <- image_read("apresentacao/imagens_apresentacao/mario_resize.jpg")
mario

#reduzimos a escala para vê-la menor
image_scale(mario,"250")

#teste com o filtro "catrom" (catmull-rom)
mario %>% image_resize("200", 'catrom')
mario %>% image_resize("70", 'catrom') %>% image_resize("400", "catrom")
catrom = mario %>% image_resize("70", 'catrom') %>% image_resize("400", "catrom")

#teste com o image_scale() simples 
mario %>% image_scale("70")
mario %>% image_scale("70") %>% image_scale("400")
sem_filtro = mario %>% image_scale("70") %>% image_scale("400")


image_append(c(catrom,sem_filtro))

#________________________________________________________________________________________

#trim

#teste com o image_trim()
#imagem original
# imp = image_read("apresentacao/imagens_apresentacao/imp_2_trim.png")
#imp

#aparando as bordas


#________________________________________________________________________________________

#rotate

#salvando imagem no objeto
# cone_detran = image_read("apresentacao/imagens_apresentacao/cone_rotate.jpg")
# cone_detran

#utilizando image_rotate() girando 90º


#________________________________________________________________________________________

#flip

#salvando imagem
# morcego = image_read("apresentacao/imagens_apresentacao/morcego_flip.jpg")
# morcego

#aplicando o image_flip()


#________________________________________________________________________________________

#border

#salvando imagem do antes e depois
# catedral_antes = image_read("apresentacao/imagens_apresentacao/catedral_antes.webp")
# catedral_antes
# 
# catedral_depois = image_read("apresentacao/imagens_apresentacao/catedral_depois.webp")
# catedral_depois
# 
# #aplicando image_border()
# catedral_antes_c_borda = image_border(catedral_antes, color="black", geometry="7x7")
# image_scale(catedral_antes_c_borda, "320")
# catedral_depois_c_borda = image_border(catedral_depois, color="black", geometry="7x7")
# image_scale(catedral_depois_c_borda, "320")
# 
# # sem a borda
# image_scale(image_append(c(catedral_antes, catedral_depois)), "450")
# 
# #com a borda
# image_scale(image_append(c(catedral_antes_c_borda, catedral_depois_c_borda)), "450")
