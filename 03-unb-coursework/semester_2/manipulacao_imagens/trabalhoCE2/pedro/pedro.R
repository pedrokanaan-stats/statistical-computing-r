# INSTALANDO O PACOTE -----------------------------------------------------

install.packages("magick")
library("magick")

#Mostra todos os "motores" do pacote, vc ten os formatos de imagens suportados,
#algumas funções de textos e fontes etc. De FALSE, tem alguns tipos como pdfs,
#pois tem pacotes melhores pra lidar com eles e tbm alguns arquivos vetoriais.
str(magick::magick_config())

# READ AND WRITE ----------------------------------------------------------

#Imagens podem ser lidas pelo caminho do diretório, por uma URL ou por um vetor (image_read).

#FUNÇÃO image_read

##image_read (90%): Lê imagens baseadas em pixels (png, jpeg, webp,gif, tiff)
##image_read_sgv: Converte desenhos matematicos em pixels
##image_read_pdf: Transforma cada página de PDF em um quadro (frame) dentro de um vetor de imagens
##image_read_video: Extrai quadros de um vídeo para um vetor de imagens (.mp4, .avi, .mov)

foto_dep <- image_read("pedro/images.jpeg")

image_read(
  path,           # Caminho do arquivo, URL ("https://...") ou vetor raw (bytes)
  density = NULL, # Resolução em DPI para formatos vetoriais (ex: "300x300" ou 300)
  depth = NULL,   # Profundidade de bits de cor (ex: 8 ou 16)
  strip = FALSE,  # Se TRUE, apaga metadados extras (EXIF, câmera, GPS) na leitura
  coalesce = TRUE # Em GIFs animados, reconstrói cada quadro completo para evitar bugs visuais
)


#FUNÇÃO image_info

image_info(foto_dep)
class(foto_dep)
typeof(foto_dep) #esse tipo é um ponteiro q aponta pro endereço de memoria onde fica a imagem
#assim, o R não precisa ficar copiando milhões de pixels, então o processamento é muito rápido

##FUNÇÃO image_write

image_write(
  image,                  # O objeto imagem do R (ex: img)
  path = NULL,            # Caminho + nome do arquivo final (ex: "sua_pasta/saida.png")
  format = NULL,          # Formato desejado (se omitido, ele descobre pela extensão do 'path')
  quality = NULL,         # Qualidade/compressão de 0 a 100 (muito usado em JPEG e WEBP)
  depth = NULL,           # Profundidade de bits de cor (ex: 8 ou 16)
  density = NULL,         # Altera o metadado de DPI (ex: "300x300")
  flatten = FALSE         # Achata camadas/transparência em um fundo sólido se TRUE
)

image_write(foto_dep, path = "pedro/cic_est.jpeg", format = "jpeg", quality = 100)
image_read("pedro/cic_est.jpeg")

# CONVERTENDO PROPRIEDADES DE UMA IMAGEM ----------------------------------

##Alterar o formato, transparência ou tipo de cor diretamente da memória do R
## gerando um novo objeto

image_convert(
  image,             # Objeto magick-image carregado no R (obrigatório)
  format = NULL,     # Novo formato: "png", "jpeg", "webp", "gif", "tiff", etc.
  type = NULL,       # Modo de cor/renderização: "grayscale", "truecolor", "bilevel", "palette", etc.
  colorspace = NULL, # Espaço de cores: "sRGB", "Gray", "CMYK", "HSL", "Lab", etc.
  depth = NULL,      # Profundidade de bits por canal de cor (geralmente 8 ou 16)
  antialias = NULL,  # Suavização de bordas serrilhadas (TRUE ou FALSE)
  matte = NULL       # Ativa (TRUE) ou desativa (FALSE) o canal alfa (transparência)
)

foto_dep_png_sem_cor <- image_convert(image = foto_dep, format = "png", type = "grayscale", matte = FALSE)


# VETOR DE IMAGENS --------------------------------------------------------

foto_leao <- image_read("pedro/leao.jpeg")

album <- c(foto_dep, foto_dep_png_sem_cor, foto_leao)



f1 <- logo
f2 <- image_convert(logo, type = "grayscale")
f3 <- image_negate(logo)
f4 <- image_charcoal(logo)

c(f1, f2, f3, f4) |> 
  image_animate(fps = 1) |> 
  image_write("pedro/demo_magick.gif")


# APRESENTAÇÃO ------------------------------------------------------------

#=========================================
#INSTALAÇÃO DO PACOTE E LEITURA DE IMAGENS
#=========================================

#Install.packages("magick")
library(magick)









#==============================
#SALVANDO E CONVERTENDO IMAGENS
#==============================







#==============================
#MANIPULANDO MÚLTIPLAS IMAGENS
#==============================

# imagem_gaslty <- image_read("apresentacao/imagens_apresentacao/gastly.jpeg")
# imagem_haunter <- image_read("apresentacao/imagens_apresentacao/haunter.png")

