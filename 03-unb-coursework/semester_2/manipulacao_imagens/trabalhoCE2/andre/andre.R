#==========================
#TRANSFORMAÇÕES GEOMÉTRICAS
#==========================

library(magick)
#resize

#salvamos a imagem em um objeto
mario = image_read("mario_resize.jpg")
mario

#reduzimos a escala para vê-la menor
image_scale(mario,"400")

#teste com o filtro "catrom" (catmull-rom)
mario %>% image_resize("70", 'catrom')
mario %>% image_resize("70", 'catrom') %>% image_resize("400", "catrom")
catrom = mario %>% image_resize("70", 'catrom') %>% image_resize("400", "catrom")

#teste com o image_scale() simples 
mario %>% image_scale("70")
mario %>% image_scale("70") %>% image_scale("400")
sem_filtro = mario %>% image_scale("70") %>% image_scale("400")

#uma ao lado da outra para fazermos a comparação
image_append(c(catrom,sem_filtro))

#________________________________________________________________________________________

#trim

#teste com o image_trim()
#imagem original
imp = image_read("imp_2_trim.png")
imp

#aparando as bordas


#________________________________________________________________________________________

#rotate

#salvando imagem no objeto
cone_detran = image_read("cone_rotate.jpg")
cone_detran

#utilizando image_rotate() girando 90º


#________________________________________________________________________________________

#flip

#salvando imagem
morcego = image_read("morcego_flip.jpg")
morcego

#aplicando o image_flip()


#________________________________________________________________________________________

#border

#salvando imagem do antes e depois
catedral_antes = image_read("catedral_antes.webp")
catedral_antes

catedral_depois = image_read("catedral_depois.webp")
catedral_depois

#aplicando image_border()
catedral_antes_c_borda = image_border(catedral_antes, color="black", geometry="7x7")
image_scale(catedral_antes_c_borda, "320")
catedral_depois_c_borda = image_border(catedral_depois, color="black", geometry="7x7")
image_scale(catedral_depois_c_borda, "320")

# sem a borda
image_scale(image_append(c(catedral_antes, catedral_depois)), "450")

#com a borda
image_scale(image_append(c(catedral_antes_c_borda, catedral_depois_c_borda)), "450")
