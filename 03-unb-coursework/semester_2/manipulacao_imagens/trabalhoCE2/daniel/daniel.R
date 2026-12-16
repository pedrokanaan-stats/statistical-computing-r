brilho = image_modulate(imagem, 
                        brightness = 200,
                        saturation = 150,
                        hue = 100
)
brilho
image_write(brilho, path="foto com brilho", format="jpg")
imagem
fotooriginalcortada = image_scale(imagem, "400")
brilhocorte = image_scale(brilho, "400")
fotooriginalcortada
brilhocorte





image_blur();

imagem_desfocada <- image_blur(
  imagem,
  radius = 200,
  sigma = 100
)

image_scale(imagem_desfocada, "400")
image_scale(imagem, "400")


image_charcoal();

imagem_carvao <- image_charcoal(
  imagem,
  radius = 2,
  sigma = 1
)
print(imagem_carvao)
image_scale(imagem_carvao, "400")




image_negate():
  
  imagem <- image_read("imagem negativa.jpg") 
imagem_negativa <- image_negate(imagem)
print(imagem_negativa)

image_scale(imagem_negativa, "400")




image_annotate()


imagem_com_texto <- image_annotate(
  imagem,
  text = "Paisagem natural",
  gravity = "south",
  location = "+0+20",
  size = 500,
  color = "white"
)
print(imagem_com_texto)

image_scale(imagem_com_texto, "400")